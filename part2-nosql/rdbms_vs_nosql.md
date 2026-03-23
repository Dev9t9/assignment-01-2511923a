## Database Recommendation

For a patient management system, I’d recommend using an RDBMS like MySQL or PostgreSQL over MongoDB. 

This mostly comes down to the ACID properties vs. BASE paradigms. Patient data needs to be 100% accurate at all times. If a doctor prescribes a new medication or updates a record, it has to be immediately consistent across the whole system. RDBMS is built for this through ACID (Atomicity, Consistency, Isolation, and Durability). It ensures that if something is written to the database, it stays there and stays correct, even if there’s a system crash or simultaneous updates.

MongoDB follows the BASE model (Eventually consistent). This is great for apps like Facebook where a status update can take a second to reach everyone, but it’s risky in healthcare. For instance, if a nurse marks a dangerous allergy in one ward, that info can’t just be "eventually" consistent. Another doctor in a different department needs to see that alert right away to avoid a life-threatening mistake. According to the CAP theorem, we have to prioritize Consistency and Partition Tolerance here, and RDBMS handles that synchronous reliability better.

My answer would shift if we added a fraud detection module. Monitoring for fraud involves scanning thousands of login attempts and payment logs in real-time. This is often unstructured data that comes in much faster than a standard EHR system handles. In that case, I’d suggest a polyglot approach: keep the core patient records in the RDBMS (MySQL) for safety, but use a NoSQL database (like MongoDB) for the high-velocity logs and the fraud module. This gives us the best of both worlds: ACID for the critical medical data and high performance for the logs.
