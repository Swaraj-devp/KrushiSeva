package com.krushiSevaCenter.service;

import java.util.List;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.krushiSevaCenter.dao.RackDao;
import com.krushiSevaCenter.entity.Rack;

@Service
public class RackService {

	@Autowired
	private RackDao dao;
	
	public List<Rack> getAllRack() {
	    return dao.findAll();
	}
	
	public boolean addRack(Rack rack) {
		try {
			dao.save(rack);
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	public boolean delete(long id) {
		try {
			dao.deleteById((int) id);
			return true;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	public Optional<Rack> getById(int id) {
	    return dao.getById(id);
	}
	public boolean updateRack(Rack rack) {
		 if (rack != null) {
			 dao.save(rack);
	            return true;
	        } else {
	            return false;
	        }
	    }
}