package com.fan.fanpages.repositories;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.fan.fanpages.models.Celebrity;

@Repository
public interface CelebrityRepository extends CrudRepository<Celebrity, Long> {
    List<Celebrity> findAll();

    List<Celebrity> findByNameContainingIgnoreCase(String name);
}
