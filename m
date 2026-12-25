Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188890;
	b=w9nckxMmkjbHR8imp/wTpr62KLx7WzNJLdLE6O/dW6LmOjZuEsvDQgb8V44GisMMDg0W
	 chGAhJQ4fFLrxJeDjzH3edK3wRC0SYO0Q5Lgmmx2GY1GMEU2i6kARwaCQpCEUlmtuCrwW
	 K2TDX8gZCWnU5WwxST2947JUE/wpQ5hJf4JVui1XDdDEDl9r77E6MM8DL+D7BruJv5ZG9
	 iod0f0ZFpCjBghDfX40VNXB3wA4d2KtY4DGp8qkYeO5vz9S1oT+AsiPoftuGfMB/KRK/a
	 RhcnXJc5K2evO4xZNFNCwIO3fBWMKibw8so6wj5qvNUmlcy4y0nPwApY82TVlSpaAuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=s0bEDQGRvprfKQQTy0m3S2XLa33BM99PpK71uFGkIzg=;
	b=uQlYrw/kn8Nlie+B4I0QsBncHq/1zTquzKbHpdTH7gxLSslUMAJHcHNA2mFSJ+zv9Xwp
	 Bdf/ITYlRBNDhcgayFG93L1weERYtZgtWOv7k1A/CfASmHuwzI3XEF0um8bBwGFPy3c94
	 dRjltD5iCK715pD8eKwqfDfiwKq3s0VSlTLSz1T7NjN3x5J07CEih/9c68tH2QlQ2xrJ2
	 GKX1ygtO8qnJGeozUXObYwcDrAYK0HrYZ1/tq2pEjn22tAQ1wobBTNHNEqDP50bukL6Zy
	 v7Bar7G2No2Sjh5lxHMSPwz5eWQjC7VdbN2jdqBHQ2gntUFo6+uCrse2lAEcmrQvlRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlfbIQ8P;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8689D606A326
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 08:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8689D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YlfbIQ8P
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f29820c39fso442903b3a.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 00:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798188890; x=1798793690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0bEDQGRvprfKQQTy0m3S2XLa33BM99PpK71uFGkIzg=;
        b=YlfbIQ8PirIWJB3OjGmVUwYFVvBwwhSmrKBSaFXMnkQooPHYBDtxIxj2Ir02UASLs6
         rXgreN6z60HhKcxmZOARc+apmUAs2t5Ba27nb/jttdqaDM8SRpBYrP3Tuzwq9WBThxOi
         cCxWLTAEvul/Mjdxk1AAy1D4NVzyHeF1ZpXh4cmF0kd+PPPjUN3GOiiDMOM8Px5Vk9eG
         icCbvFxbhpWUTT6dsXm68suF2RiD9CkqpxfTdiVPTw0es4WRR0HDWQ6e5Bt4pwlvhW39
         73ACm1Y9Ey9VAkne0y958cgIhV5cWrv+6w7D5PHiGYuMO7X06AYujG3n1u0IfgYc9Yqu
         fSVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798188890; x=1798793690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0bEDQGRvprfKQQTy0m3S2XLa33BM99PpK71uFGkIzg=;
        b=rUBGk188r+nGchQBcuNGFTB/lqwWAunP3bfgAGZyDMjmsjJMIUB/1uag2xnUgxF8S1
         EYUhHe39f3noobr/K5SGjMia90fodCR2yIIKl18LlvJRhHUByyxzOA8n5t+lMWZ1YGt7
         pCs+fUNmYBmx0kdB6iYUgu4WlKddGuiciAMv4zCsvsoAkqwpGo8i07wKBLJ2BhLlrUw7
         9/GfQI5n9tBvlMyyjtDp4j5hlWO5931+N1+VwF8m7A0F28maJNbqPo77AXTh3ShQpEOh
         XBn4Ik85X/S3hzG/tWfI77cqyWvOKRSHnv8SDWSYazi99sEgALdB+TL3uvK+V3RkGw4u
         OPLg==
X-Gm-Message-State: AB4q+uFU2kco8dpNPQPAUC8nqYiIgCk6JRA4x4m5RpVKNop4TNh4e9Nc
	pBnRHJfk+33u0vMdbZH4ktRBpJ1osMeEgFHdPYG7hI8SNcOXcFCkIboru+k5nN2cy9M=
X-Gm-Gg: AZFdTZdPPtKf+m54CrggS9Yjk1XFVjOsCOoN81pSmUNYvrKw1pTqH8uxtfaFpvqxdxT
	2gmnPVtGqwHwaW4+x2Z4jP9TGFP8aN8ffKlhs9dhPjtdGZQrxdwZqQJzrv/WpXKNvI86D5/8I41
	EtvI0y7TBnkdUhO745qECvzTW4KuGsrZ3IlbHBitsNUeVFTJq1o9K47Tzy7/sVg3ByN+JkJdJmG
	F6wgnkaBktrihAVm63NgWVZwKa9nqvaoIOADa0zNWZ+adSBgibdeVRYgO9VeJ49cROUfCv9GJ++
	Yuop/sRlml4gOq5LcUiMuA7JCjtiARiEbdBIfyFTMVs/uYIM6aZJX2NMi8n0+oDx6tnI/Z2VIzl
	2aRvdUObXVPwLE2sCPzW+8Tt0uKrKNLRHTnXp23E1RBLxVHzw3MKG0IlbnlH6YFeaTcRtAnE5m3
	PjMOzOB8239gewNs3EY5t7pG55y0APStUcG/Nn7ijZQMP/rhKv/0az2JS9ivu7b1wf4S4x18Wb0
	0u+3wV9YtCzj/2Xd5X7tkajMvXkfgnHQ+zXEchc6fMWA/R5ifUiGp4q2XksZci3JZ/28gzmyRv9
	Y4inPw67RKu6BxojoNGwrYQu4BdaaftE5zWTGzhL6lOnE3TcmpKCtMmEVZfqVYTcYeQXqr5Acg7
	n9M4p1x8=
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8f274d71fbamr8975129b3a.25.1798188889648;
        Fri, 25 Dec 2026 00:54:49 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm14503837b3a.30.2026.12.25.00.54.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 00:54:49 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: johan@kernel.org
Cc: linux-usb@vger.kernel.org
Subject: [PATCH] USB: serial: cypress_m8: Fix two races in cypress_send()
Date: Fri, 25 Dec 2026 16:54:47 +0800
Message-ID: <20261225085447.37214-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cypress_send() tests write_urb_in_use under priv->lock but sets it only
after dropping the lock. Concurrent accesses to priv->write_urb_in_use 
in the completion callback and a tty write can therefore change its
value between the test and the set in cypress_send().

Similarly, cypress_send() also checks cmd_ctrl under the lock and reads
it again without the lock to size the packet and clear the flag.

Claim the URB in the critical section that tests it, save cmd_ctrl while
holding the lock, and set cmd_ctrl under the lock in
cypress_set_termios().

This potential bug was found by an experimental static analyzer 
for concurrency bugs. The fix was assisted by an AI assistant (Claude).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/usb/serial/cypress_m8.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/serial/cypress_m8.c b/drivers/usb/serial/cypress_m8.c
--- a/drivers/usb/serial/cypress_m8.c
+++ b/drivers/usb/serial/cypress_m8.c
@@ -690,6 +690,7 @@
 	struct cypress_private *priv = usb_get_serial_port_data(port);
 	struct device *dev = &port->dev;
 	unsigned long flags;
+	int cmd_ctrl;
 
 	if (!priv->comm_is_ok)
 		return;
@@ -703,6 +704,7 @@
 		spin_unlock_irqrestore(&priv->lock, flags);
 		return;
 	}
+	priv->write_urb_in_use = 1;
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	/* clear buffer */
@@ -727,7 +729,8 @@
 	if (priv->line_control & CONTROL_RESET)
 		priv->line_control &= ~CONTROL_RESET;
 
-	if (priv->cmd_ctrl) {
+	cmd_ctrl = priv->cmd_ctrl;
+	if (cmd_ctrl) {
 		priv->cmd_count++;
 		dev_dbg(dev, "%s - line control command being issued\n", __func__);
 		spin_unlock_irqrestore(&priv->lock, flags);
@@ -739,8 +742,12 @@
 					&port->interrupt_out_buffer[offset],
 					port->interrupt_out_size - offset,
 					&priv->lock);
-	if (count == 0)
+	if (count == 0) {
+		spin_lock_irqsave(&priv->lock, flags);
+		priv->write_urb_in_use = 0;
+		spin_unlock_irqrestore(&priv->lock, flags);
 		return;
+	}
 
 	switch (priv->pkt_fmt) {
 	default:
@@ -754,11 +761,7 @@
 	dev_dbg(dev, "%s - count is %d\n", __func__, count);
 
 send:
-	spin_lock_irqsave(&priv->lock, flags);
-	priv->write_urb_in_use = 1;
-	spin_unlock_irqrestore(&priv->lock, flags);
-
-	if (priv->cmd_ctrl)
+	if (cmd_ctrl)
 		actual_size = 1;
 	else
 		actual_size = count +
@@ -781,7 +784,7 @@
 	}
 
 	spin_lock_irqsave(&priv->lock, flags);
-	if (priv->cmd_ctrl)
+	if (cmd_ctrl)
 		priv->cmd_ctrl = 0;
 
 	/* do not count the line control and size bytes */
@@ -949,13 +952,13 @@
 	} /* CT_CYPHIDCOM: Application should handle this for device */
 
 	linechange = (priv->line_control != oldlines);
+	if (linechange)
+		priv->cmd_ctrl = 1;
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	/* if necessary, set lines */
-	if (linechange) {
-		priv->cmd_ctrl = 1;
+	if (linechange)
 		cypress_write(tty, port, NULL, 0);
-	}
 } /* cypress_set_termios */
 
 
-- 
2.46.0

