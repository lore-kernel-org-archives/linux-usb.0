Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960024;
	b=N8quKkBcK0kiDbdDi/OK3ILhRkbKgfL1C6Noc/PNVUPfjkzTRxapE/pPHePS5h6ODDoP
	 UFSTuvmye0FCH2XIUDscEhTUM1WcNk2NiLmDua1+UroG6LZ0hm3+dfMqbRSECkZ7g5TNL
	 NUlT52O9ilmGFGkgkCmregKJEfPr/yjj659vemG5mu+poLKAHclhrNdQ6N2WvENpAWEfm
	 GDW+niG6CiUQ5VI4OAqa11UrEdl583IsuFcsOWuyccL39a48/xGd8wd0PxgKVeokAo8hP
	 WAfO4LNLcuylpbY7RyCDDOwI3QpDV7bMvFx5NSwoR+88klSTaNPswNLnDuQbW0afzYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
	b=rSvl/G5l7eqmcfICVrSERvI8qL+HTHamdr7455soRK61K3xvDHGqnz6ZP579HBjLbNqc
	 s2vlT1j6RnxaujUDhmiAYBuOxWJ+N8zdkeOerUjPQ1K8NCC2L7+AutBu755A51/UOPpuW
	 Q/1NuJfbt6TdJVGN/EA7npH5ET8YQTOoApIo2NjTD7yqTOP8qbYV6TR22MrxlU7UcRpjQ
	 drZVI95h+gRwiWahoZERJoWLXspbULsYQorvs0O+VB2+C/mVhvyFk7J4rvIBsSbZOwGol
	 zu6Iq/24jMoYuxP4nZvAaIQIpfHPpHfv7M69FcUi8RiAp7sQ+4DvTKG0HG3WV/+ANOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmLFxkBI;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72CC606A323
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72CC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmLFxkBI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so75532705e9.2
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960022; x=1796564822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
        b=fmLFxkBIYhhrokpLnaGTbzBBxey0IyV6zcSblmVmLjQ4M+bEoRnNwpRSmkiUPg8H4e
         S+sk55nxUieQRif2QbXkgrfjPQhVpTf/VI3H8s3rljuwzLPW71GGQuBuAHsSUKwsUmqp
         cvhxQlBKVYm2/jgZyLWf38ndRsB+kYABvtHCuaEOpI5smL5EACBn3Xn8D0ClwyXs4EEO
         xpR5Aac4XIRTMoCQ2ZH14zxXNYfquWiQo3EiI6wLH9W90/MVNWE3oQDoj3mR2A1zS2qv
         zzXn4xrGLi2cTjWuoSCkDV0+QzbeBRq4akYRjRvcpSLdVR4K2/S5o+yWD3h1xNZUCgVE
         C3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960022; x=1796564822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
        b=XyPJLcan3xDOs0dt7v9THgVC3HHhm0ZKXDTXQ4vLYu6ONJUT9tplkTIeAHFfhxXbVI
         2aoYc7rRc0bvRJLnw/JVPJiQkbzfDd9KHjowJWbspwc48mTsViOuiBmA5Spt2Kc5DTkd
         EaVqXywESxqJ0C3xPTZzTer45Rv+fu3eXERjiYKfsH0gCAzhTRqhqFo0xCT0rmujvp+t
         vCdDReDX4JSLszr1UEbtM2V77b6/b+ZazieYLmH+nucAEObHn95xrMWRgZsiipaIqyE1
         iUdgdMrrz5f2E33Gq+YhpcbziqNwmVn3eg9CM9nBA3OlbyNag9saDPPIR3Nx9DghBTwD
         0Ujg==
X-Forwarded-Encrypted: i=1; AL+hErGyQiHFoT1Iu/EdqG+EWy7lVi1e2u6/IOnE7GqXcVQmlBfgAgDgRLWoluBhgU/C+86UQRzEdASz6Ys=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RXU5ccWElkTrzFFblW2OHEhBzhikHkonMvNyF8wqKKeZTahi8
	6/2vkv3qE8dn2XRKqsfhwtJVEHOruEEUwPOLWeqEm6y8XTVNjp0NUmPv
X-Gm-Gg: AZFdTZe0717Ury8yJ+32ajTPYDewyaLDeNKFR+kMa+ONTdfsjQ7DXdi3Lt8ybuzCcNn
	x4n5xqYS5NxKKwGQ2U6EO782meUZp3blhkVI5ix2fdsoGP0V+6gVP8fjUGQBbY2cEkQ5TkRO0kp
	6MpeRMJ0jGQefIrucTJJe8Jj2CkDa8FRI5W0U/Iw3I/qtNhitIApq8VMufb4bYy7FzAUvhG6MDm
	6S0C0UBMGIv+f+YSo428tUt0RAdSnuu+5YjjgwROi4dRl1DZox7d/sxMKB6Ms72B4lKKYVO/4m0
	0eUHUwmNVBzj5bL2QT09jT0WvPsahuu6UtcXTdX/caOKy7e/4vaNbV0hm2P5TcNRZLlxpxRFvcs
	gtoqFcT1DhvjafBTHtrvQo/M2vREJlYaV/b7GNzLB92v/BtWB+3A6w6oUH1E9AFL1M7nVFyRqTD
	pAco94tTKVudKU0xWFOlgoM49mEsIsRGxoatVG4u76RkszRO8knZt+hi/WNzFksKmSYU0z5H14Z
	rzyX5MlmGpbcVJMX3eRaXuZ6IZFJF7jHufcQj4N8LvVeXSXR9HfKidPwhMzMvNuFHRf58367s+8
	jGWz6mV88LEzrZIUBq1qLFiT+zggCX5/qNarrMLCqGe2/asUg6sKDZ/E
X-Received: by 2002:a05:600c:828e:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bb8878702emr647406115e9.0.1795960022039;
        Sun, 29 Nov 2026 05:47:02 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm891116685e9.3.2026.11.29.05.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:47:01 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Sun, 29 Nov 2026 15:44:40 +0200
Message-ID: <20261129134442.579-5-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. User space can change it through
power/wakeup.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which now runs only after the system has resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 053571027182..a0e28ec715bd 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/usb/typec_mux.h>
@@ -462,6 +463,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	/* pmic_glink reports the notifications as wakeup events */
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
