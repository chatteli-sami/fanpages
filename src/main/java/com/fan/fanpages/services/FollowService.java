package com.fan.fanpages.services;




import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.fan.fanpages.models.Celebrity;
import com.fan.fanpages.models.Follow;
import com.fan.fanpages.models.User;
import com.fan.fanpages.repositories.FollowRepository;

import java.util.List;
import java.util.Optional;

@Service
public class FollowService {

    @Autowired
    private FollowRepository followerRepository;

    public boolean followCelebrity(User user, Celebrity celebrity) {
        if (followerRepository.existsByUserAndCelebrity(user, celebrity)) {
            return false; 
        }

        Follow follow = new Follow();
        follow.setUser(user);
        follow.setCelebrity(celebrity);
        followerRepository.save(follow);
        return true;
    }

    public void unfollowCelebrity(Long userId, Long celebId) {
        Optional<Follow> f = followerRepository.findByUserIdAndCelebrityId(userId, celebId);
        f.ifPresent(followerRepository::delete);
    }

    public long countFollowers(Celebrity celebrity) {
        return followerRepository.countByCelebrity(celebrity);
    }

    public List<Follow> getFollowers(Celebrity celebrity) {
        return followerRepository.findByCelebrity(celebrity);
    }

    public boolean isFollowing(User user, Celebrity celebrity) {
        return followerRepository.existsByUserAndCelebrity(user, celebrity);
    }
}

