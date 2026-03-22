package carhistory.demo;

import jakarta.annotation.PostConstruct;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.client.RestTemplate;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

@Controller
public class HomeController {

    @Autowired
    private UserRepository userRepository;

    private final String TURNSTILE_SECRET_KEY = "0x4AAAAAACuFbwpqiXrbYVQR2iGmFHLumro"; // 테스트용 시크릿 키

    @PostConstruct
    public void init() {
        if (userRepository.findById("admin").isEmpty()) {
            userRepository.save(new User("admin", "1234"));
        }
    }

    @GetMapping("/")
    public String home(HttpSession session, Model model) {
        String username = (String) session.getAttribute("username");
        if (username != null) {
            model.addAttribute("username", username);
        }
        return "index";
    }

    @GetMapping("/login")
    public String login() {
        return "login";
    }

    @PostMapping("/login")
    public String loginPost(@RequestParam String username, 
                            @RequestParam String password,
                            @RequestParam("cf-turnstile-response") String turnstileResponse,
                            HttpSession session, 
                            Model model) {
        
        // 1. Turnstile 검증
        if (!verifyTurnstile(turnstileResponse)) {
            model.addAttribute("error", "보안 검증(Turnstile)에 실패했습니다. 다시 시도해주세요.");
            return "login";
        }

        // 2. 로그인 로직
        Optional<User> user = userRepository.findById(username);
        if (user.isPresent() && user.get().getPassword().equals(password)) {
            session.setAttribute("username", username);
            return "redirect:/";
        } else {
            model.addAttribute("error", "아이디 또는 비밀번호가 일치하지 않습니다.");
            return "login";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    private boolean verifyTurnstile(String responseToken) {
        if (responseToken == null || responseToken.isEmpty()) return false;

        RestTemplate restTemplate = new RestTemplate();
        String url = "https://challenges.cloudflare.com/turnstile/v0/siteverify";

        Map<String, String> body = new HashMap<>();
        body.put("secret", TURNSTILE_SECRET_KEY);
        body.put("response", responseToken);

        try {
            Map<String, Object> response = restTemplate.postForObject(url, body, Map.class);
            return response != null && (Boolean) response.get("success");
        } catch (Exception e) {
            return false;
        }
    }
}
