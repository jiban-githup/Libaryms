package com.library.util;

import org.hibernate.SessionFactory;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;
import org.hibernate.cfg.Configuration;
import org.hibernate.service.ServiceRegistry;
import com.library.model.Book;
import com.library.model.Member;
import com.library.model.BorrowRecord;

public class HibernateUtil {
    private static SessionFactory sessionFactory;

    public static SessionFactory getSessionFactory() {
        if (sessionFactory == null) {
            try {
                Configuration configuration = new Configuration();
                
                // Add annotated classes
                configuration.addAnnotatedClass(Book.class);
                configuration.addAnnotatedClass(Member.class);
                configuration.addAnnotatedClass(BorrowRecord.class);

                // Configure from hibernate.cfg.xml
                configuration.configure();

                ServiceRegistry serviceRegistry = new StandardServiceRegistryBuilder()
                        .applySettings(configuration.getProperties()).build();

                sessionFactory = configuration.buildSessionFactory(serviceRegistry);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return sessionFactory;
    }
}
