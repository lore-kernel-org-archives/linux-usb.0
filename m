Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054663;
	b=Ro2msnOSPpo7rTzjnW8bF/sSC6jBN5joCDrVe5/Sl62WtX/wBu2yLNolsXeeZPE1Ezpx
	 5m2ll+O3QUxCGxdX4n3RAB4IXYLoHl1N/gV5CcBjFzmI4dVSNs95j9PuzSPNVzkhVx6j2
	 jNbD0DNFbjTBQg2n+XM91M8MIaBU7tXsaKk8JT5HoEG+BC8unet7y7HX1Clk6dfeHKffq
	 KwAGN6IdwxYM/4poSWl7Kl6SrtWU96baPUhHrJA/t1JJ+Rldr+PbKnB5JkkJgXCGM10Df
	 DVml1ZfInmnp74FoB8CyWNb3Eb/bqz++bgl9UDoNVBmZAq5PaSRqgxv4lY1eCxZu1gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zZK+eZQf6vQzlY2bt9hSqz03A8meZde7Y38fn7RQi8M=;
	b=VQcnXjzi0vbk3liMVwKesIC+K5JWJhvfcu5UuxiO+nJAmKv6VvUut7Q84Ff9IH4nK5zG
	 l04QLMp96pEvCgThyYNqGBZj6+I3N+oHNbo5/rurVPENwZyMIOWeTWViTsncjnkEKgHhV
	 qtPIV81fENxWWZf0/Lx4AnKCuOGk/zO9vwNi3QaxwNDZDE/oTrN+BKn/l70U06jyaDGwb
	 fe20SiYOgaEoc6lC1URuzpU1sVRfYmPApcxq2lL1nRy9jJDz6BdR0o7tfg2titueoiaTc
	 tBOr6FR8NwRJApNkXd4SCXbXvx616hPn3JnG6lfjTmaII2eGVn9FBfnkm3OFau1pQyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x3flZZCw;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F37606A682
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F37606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x3flZZCw
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1586242966b.3
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 08:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054661; x=1796659461; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZK+eZQf6vQzlY2bt9hSqz03A8meZde7Y38fn7RQi8M=;
        b=x3flZZCw+I5vDMkyJi74fVRNEUKN9E5BTDae5V+7UCNEVjTuFEw+R6fkq/xFsFWoR9
         hcdCoG3SAc3QvKjfMfG/c+taNMbnyavbqZ9IwL6y48zWk7Hdol20g0pNZ1VUoYsTNC15
         fLWrBS/jOAxSmJBOKSgT6h1J3fZ4JjW3S7MthIdZnv5MxIq1rzewSMrgW55mnruARKuJ
         bwJWLCrf6zKNHNl6rd9BST/b2Phmfz1nMbzLzn4+/IiFu3b8RvTsbSl9WOngryRMgJUp
         jqJs0ZgEhwQX2AclOJqmVqPqCJK8tTNUw81hOp4o7smqlG3LZiEwiAL5abDxStz0aTRo
         qpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054661; x=1796659461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZK+eZQf6vQzlY2bt9hSqz03A8meZde7Y38fn7RQi8M=;
        b=f1zTdQXb46yvkmx/XdVCisjKocP6E1/v5h1YcoRg+6Do9Zia/k9+ySKEWDQ9yjjLrK
         +0oAPFVtL+vPviVATNDzH/3j6DIMy4GO3tsosIXJnPmZHAvrMPSsF+tl2gfOizFpf495
         3J95Br7YaCcrEkoxQxbVP50YK8BRvYNBqOW89/9Lu5UStpBtqGN4kqSPkvGgBRN7YPeK
         BUS4mqWGv8Mt2THpy4wPP3tzKppGXt+GEBAWLs1DE8bO/ykEpTImkSOUtVNN/Nhg6C1y
         tSoxVbtz8UcitmBJuYJ7DBGkMnSlZzGm/uzy2fjoHt7TDQlKA3I0xwytjw2BTr5wlVMW
         zJhQ==
X-Forwarded-Encrypted: i=1; AL+hErEhMepzXO6XOlrThqMPG6U/sDWbYEtEyoP5O2mHiBrH3SXZ0mH/lIXcrPQv4AxNvyv1yePZg6SGFc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nUBtDjbHWo0YqEPC37/7KFAMRURlF3cKqX1dkU3caoU4FVZ3N
	eB/t17cEKlgXCeedd+HEg16RqtrsMsQo5rW908YqqigNH2TSBcvEfMMh7L61hzHxdCM=
X-Gm-Gg: AZFdTZcax13GyBE49m8cZzzqMAx+2A6ZnviuUl3Ww1mPf49ibAQsUCmDSM6eNmnVOEN
	eO/U+DWeYu1HRpdIluvJ/8nz2e3f1+8q6i2pI/Cp6nODeuuQCLV1vNtOBxd8abR96Ar6tIaLmJe
	g/UPaBC9giHNt3mUiM5/Qhld6dx/DzHc/PLBmQeVd8leFIDvF/gHZbs5nPRmaz2msfwh0pQ1VJV
	OdcIWSxUCH918j7T2/mJXqfautE1vZM8kX3KFzfGSnYhk0wd7mry0TlXutZ6BLq6H3WrZ/CoXUP
	WPj8tbNTxd+5ljJGuHooMULQ07xRxh+3m5Ntxv7CWk64pLHIBWj7TGb+laE2G3suWxz487DlvW5
	9IyKXKRBBOOwsxN7KmhqQ81ohxagd5vWX43Pvhs7Lx5vVR+lhbJSktNqDTUVAmRM06OJ5AaSd/S
	mo2CjuTwuXYipCqmiA8u9qymdpKSHiUWPsxbshXJ8fvPFHrgteI6+LiOMYfzMDTo3Yz332trRGe
	UBM4a3+DO1LgJ1gGoPvt14uhlbZ6YMSNISklfhzGsIVziXebLkjZlQyIwC8eUNp8TFJv4cvZhiY
	IKuY51Tbb5acPRSb5HdcnPVeeK0gubgbbPR/vYgGMhowepGj5ienuHzocg3X2+YJ680eUFpoeYV
	RrIPmXT/P+WiNxsFQIA==
X-Received: by 2002:a17:907:d01:b0:c51:8f06:99c0 with SMTP id a640c23a62f3a-c518f06aa3dmr1704720666b.25.1796054661131;
        Mon, 30 Nov 2026 08:04:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:04:00 +0000
Subject: [PATCH v3 2/4] usb: typec: tcpm/tcpci_maxim: init wakeup before
 irq
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-max77759-wait-v3-2-1ee9034dd228@linaro.org>
References: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
In-Reply-To: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Badhri Jagan Sridharan <badhri@google.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 Amit Sunil Dhamne <amitsd@google.com>, kernel-team@android.com, 
 linux-usb@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

max_tcpci_probe() requests the TCPC interrupt before it initialises
the wakeup source of the device. Since the interrupt is level
triggered, an already asserted alert can trigger the interrupt handler
before devm_device_init_wakeup() is called. Its pm_wakeup_event() does
nothing while the device has no wakeup source, so the wakeup event of
such an early interrupt is not recorded, meaning the system is then not
prevented from suspending for PD_ACTIVITY_TIMEOUT_MS while handling
that alert.

When the driver unbinds, devres works in reverse order and in this case
removes the wakeup source before it frees the interrupt, which leaves a
similar window.

Call devm_device_init_wakeup() before devm_request_threaded_irq(), so
that the wakeup source exists for as long as the interrupt handler can
run.

Fixes: 6f413b559f86 ("usb: typec: tcpci_maxim: Chip level TCPC driver")
Cc: stable@vger.kernel.org
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index 6e202171f57a..2bb306b6b1f9 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -528,16 +528,16 @@ static int max_tcpci_probe(struct i2c_client *client)
 
 	chip->port = tcpci_get_tcpm_port(chip->tcpci);
 
+	ret = devm_device_init_wakeup(chip->dev);
+	if (ret)
+		return dev_err_probe(chip->dev, ret, "Failed to init wakeup\n");
+
 	ret = devm_request_threaded_irq(&client->dev, client->irq, NULL, max_tcpci_irq,
 					(IRQF_TRIGGER_LOW | IRQF_ONESHOT), dev_name(chip->dev),
 					chip);
 	if (ret < 0)
 		return ret;
 
-	ret = devm_device_init_wakeup(chip->dev);
-	if (ret)
-		return dev_err_probe(chip->dev, ret, "Failed to init wakeup\n");
-
 	return 0;
 }
 

-- 
2.56.1.839.g22a8290db9-goog

