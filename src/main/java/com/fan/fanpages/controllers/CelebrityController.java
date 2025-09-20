package com.fan.fanpages.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.fan.fanpages.models.Celebrity;
import com.fan.fanpages.models.Follow;
import com.fan.fanpages.models.User;
import com.fan.fanpages.services.CelebrityService;
import com.fan.fanpages.services.FollowService;
import com.fan.fanpages.services.UserService;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;

@Controller
public class CelebrityController {
    @Autowired
    private UserService users;

    @Autowired
    private CelebrityService celebrities;

    @Autowired
    private FollowService followers;

    @GetMapping("/home")
    public String home(Model model, HttpSession session, @RequestParam(required = false) String search) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        User user = users.findById((Long) session.getAttribute("userId"));
        model.addAttribute("user", user);

        List<Celebrity> allCelebs = celebrities.all();

        model.addAttribute("celebrites", allCelebs);
        allCelebs.forEach(celeb -> {
            long count = followers.countFollowers(celeb);
            celeb.setFollowerCount(count);
        });

        return "home.jsp";
    }

    @GetMapping("/search")
    public String searchCelebrities(@RequestParam("keyword") String keyword, Model model) {
        List<Celebrity> results = celebrities.searchByName(keyword);
        model.addAttribute("results", results);
        model.addAttribute("keyword", keyword);
        return "search.jsp";
    }

    @GetMapping("/celebrities/new")
    public String addPage(@ModelAttribute("celebrity") Celebrity celebrity, Model model, HttpSession session) {

        User user = users.findById((Long) session.getAttribute("userId"));
        model.addAttribute("user", user);

        return "PageCreate.jsp";
    }

    @PostMapping("/celebrities")
    public String createBook(@Valid @ModelAttribute("celebrity") Celebrity celebrity, BindingResult result) {

        if (result.hasErrors()) {
            return "PageCreate.jsp";
        }

        celebrities.create(celebrity);

        return "redirect:/home";
    }

    @GetMapping("/celebrity/{id}")
    public String showPage(Model model, @PathVariable("id") Long id, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        User user = users.findById((Long) session.getAttribute("userId"));
        Celebrity celebrity = celebrities.findById(id);

        boolean isFollowing = followers.isFollowing(user, celebrity);
        long followerCount = followers.countFollowers(celebrity);
        List<Follow> followerList = followers.getFollowers(celebrity);

        model.addAttribute("celebrity", celebrity);
        model.addAttribute("user", user);
        model.addAttribute("isFollowing", isFollowing);
        model.addAttribute("followerCount", followerCount);
        model.addAttribute("followerList", followerList);

        return "celebrity.jsp";
    }

    @PostMapping("/celebrity/{id}/follow")
    public String followCelebrity(@PathVariable("id") Long id, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        User user = users.findById((Long) session.getAttribute("userId"));
        Celebrity celebrity = celebrities.findById(id);

        followers.followCelebrity(user, celebrity);

        return "redirect:/celebrity/{id}";
    }

    @PostMapping("/{id}/unfollow")
    public String unfollowCelebrity(@PathVariable Long id, HttpSession session) {
        Long userId = (Long) session.getAttribute("userId");
        followers.unfollowCelebrity(userId, id);
        return "redirect:/celebrity/{id}";
    }

    @GetMapping("/celebrities/edit/{id}")
    public String editCelebrity(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }
        User user = users.findById((Long) session.getAttribute("userId"));
        model.addAttribute("user", user);

        Celebrity celebrity = celebrities.findById(id);
        model.addAttribute("celebrity", celebrity);
        return "edit.jsp";
    }

    @PostMapping("/celebrities/update/{id}")
    public String updateCelebrity(@Valid @ModelAttribute("celebrity") Celebrity celebrity, BindingResult result,
            Model model, HttpSession session, @PathVariable("id") Long id) {

        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        Celebrity existingCelebrity = celebrities.findById(id);
        if (existingCelebrity == null) {
            return "redirect:/home";
        }

        Long userId = (Long) session.getAttribute("userId");
        if (!existingCelebrity.getUser().getId().equals(userId)) {
            return "redirect:/home";
        }

        if (result.hasErrors()) {
            model.addAttribute("celebrity", celebrity);
            return "edit.jsp";
        } else {
            celebrity.setId(id);
            celebrity.setUser(users.findById(userId));
            celebrities.update(celebrity);
            return "redirect:/celebrity/{id}";
        }
    }

    @RequestMapping(value = "/celebrities/delete/{id}")
    public String destroy(@PathVariable("id") Long id, HttpSession session) {
        if (session.getAttribute("userId") == null) {
            return "redirect:/";
        }

        Celebrity celebrity = celebrities.findById(id);
        if (celebrity == null) {
            return "redirect:/home";
        }

        Long userId = (Long) session.getAttribute("userId");
        if (!celebrity.getUser().getId().equals(userId)) {
            return "redirect:/home";
        }
        celebrities.delete(id);
        return "redirect:/home";
    }
}
