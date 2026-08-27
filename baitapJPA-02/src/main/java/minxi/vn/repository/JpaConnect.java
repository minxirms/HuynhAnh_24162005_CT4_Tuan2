package minxi.vn.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JpaConnect {

    private static final EntityManagerFactory factory = 
            Persistence.createEntityManagerFactory("jpa-hibernate-sqlserver");

    public static EntityManager getEntityManager() {
        return factory.createEntityManager();
    }
    
}