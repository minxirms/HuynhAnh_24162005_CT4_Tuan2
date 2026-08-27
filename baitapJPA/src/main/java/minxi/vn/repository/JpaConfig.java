package minxi.vn.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public interface JpaConfig {

    EntityManagerFactory factory = Persistence.createEntityManagerFactory("jpa-hibernate-sqlserver");

    static EntityManager getEntityManager() {
        return factory.createEntityManager();
    }
}