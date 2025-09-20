package com.fan.fanpages.services;



import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.fan.fanpages.models.Celebrity;
import com.fan.fanpages.repositories.CelebrityRepository;

@Service
public class CelebrityService {

    @Autowired
    private CelebrityRepository repository;

    public Celebrity findById(Long id) {
        Optional<Celebrity> result = repository.findById(id);
        if (result.isPresent()) {
            return result.get();
        }
        return null;
    }

    public Celebrity create(Celebrity celebrity) {
        return repository.save(celebrity);
    }

    public CelebrityService(CelebrityRepository repository) {
        this.repository = repository;
    }

    public List<Celebrity> all() {
        return repository.findAll();
    }

    public Celebrity update(Celebrity celebrity) {
        return repository.save(celebrity);
    }

    public void delete(Long id) {
        repository.deleteById(id);
    }

    public List<Celebrity> searchByName(String keyword) {
        return repository.findByNameContainingIgnoreCase(keyword);
    }

    public List<Celebrity> getAllCelebrities() {
        return repository.findAll();
    }
}
