package com.fan.fanpages.repositories;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.fan.fanpages.models.Celebrity;
import com.fan.fanpages.models.Follow;
import com.fan.fanpages.models.User;

@Repository
public interface FollowRepository extends JpaRepository<Follow, Long> {
    boolean existsByUserAndCelebrity(User user, Celebrity celebrity);
    long countByCelebrity(Celebrity celebrity);
    List<Follow> findByCelebrity(Celebrity celebrity);
    List<Follow> findByCelebrityId(Long celebrityId);
    boolean existsByUserIdAndCelebrityId(Long userId, Long celebrityId);
    List<Follow> findByUserId(Long userId);
    Optional<Follow> findByUserIdAndCelebrityId(Long userId, Long celebrityId);
}
