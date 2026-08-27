package minxi.vn.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import minxi.vn.entity.Category;
import minxi.vn.entity.Video;

public class JpaConnect {

    public static void main(String[] args) {
 
        EntityManager enma = JpaConfig.getEntityManager();
        EntityTransaction trans = enma.getTransaction();

        try {
            trans.begin();

            Category cate = new Category();
            cate.setCategoryname("Iphone");
            cate.setImages("abc.jpg");
            cate.setStatus(1);

            Video video = new Video();
            video.setVideoId("v01");
            video.setTitle("Review iPhone 15");

            cate.addVideo(video);

            enma.persist(cate);

            trans.commit();

        } catch (Exception e) {
            e.printStackTrace();
            if (trans.isActive()) {
                trans.rollback();
            }
        } finally {
            enma.close();
        }
    }
}