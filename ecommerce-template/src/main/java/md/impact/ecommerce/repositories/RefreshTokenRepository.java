package md.impact.ecommerce.repositories;

import md.impact.ecommerce.entities.RefreshToken;
import org.springframework.data.jps.repository.jpaRepository;

import java.util.Optional;

public interface RefreshTokenRepository extends JpaRepository<RefreshToken, Long> {

    Optional<RefreshToken> findByToken(String token)
}


