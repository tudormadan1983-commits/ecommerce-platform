package md.impact.ecommerce.repositories;

import md.impact.ecommerce.entities.Product;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ProductRepository extends JpaRepository<Product, Long>{

    List<Prouct> findALlByOrderByIdAsc();

    List<Product> findByCategoryIdOrderByAsc(Long CategoryId);
}


