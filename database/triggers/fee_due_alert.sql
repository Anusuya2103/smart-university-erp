-- ============================================================
-- Trigger: trg_fee_overdue
-- BEFORE UPDATE ON fees
-- Auto-sets status to 'overdue' if past due date
-- ============================================================

CREATE OR REPLACE TRIGGER trg_fee_overdue
BEFORE UPDATE ON fees
FOR EACH ROW
DECLARE
BEGIN
    -- If status is 'pending' and due_date has passed, set to 'overdue'
    IF :NEW.status = 'pending' AND :NEW.due_date < SYSDATE THEN
        :NEW.status := 'overdue';
    END IF;
    
    -- If payment is recorded, update status to 'paid' automatically
    IF :NEW.paid_date IS NOT NULL AND :OLD.status != 'paid' THEN
        :NEW.status := 'paid';
    END IF;
    
END trg_fee_overdue;
/
