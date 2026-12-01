Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115051;
	b=k794gRhmpI4r85SWSQ+qKj/3poMl0iQYCuWLKPtHhH3qChAcO7/HYf4MfIfj68zF686H
	 F9f0GyiKOptvZXD7jLmUOOZ5oqXklD29hVTcF7KVCTtP7j9GW8PKK1aY+IPibYRR5/QAv
	 XduZRxVcoZ5rXKKnxZNn0L8RZ32lqBs6y9rXeMQhJv3MnQspIH0DF3wn2F/smkJ0GDzTG
	 d3RxXUKELui3onPTEgTb+QjWg1352FJb7gcpfGRDX6+obGL/w7RneUXP+T67uHWfn/3ac
	 MzGY4l1XL/R+Ylojf1yCqR9WJMapb+L/V4tZvZ8+1AlHK5Pgi72j/uQzC8N8c7k7ALg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EQQVIsXoZjdMoppybxKWlpdQdK4p3rUkQZgljsGM/Zw=;
	b=lVN31HKTY3FAgL8fXJz0fITboVi6IQG6H7p/fZYUWqHUtfwEFJQKG/gnb4C3++x4nRcF
	 WXAdYJZjEAx1v/3QAzWVZeZvr+Ao/s1sBq0uq9nBHYoPAXKoesXe56MsjqqsTz59QcHQh
	 iuXAD9BmTU2JQ1tBtxSqMhzRW9XCMg3M17EmYpIRSuTVcwXON/aTdp4zv2jjk4uVrWwbS
	 73cMOU919OYvAnNL3N3AfixISWsZWXzVVL7Ydmb0kN0V5C3SZsFygRZYHNqpzpLBD0ry/
	 qF2aTUZpT9MR6CjXSwLWYEN/O4aqFcshwm+S9UPv487DL788D2bTt4HLJV5RlYQjPNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JGZMxHAc;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D9C606A32A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 08:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D9C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JGZMxHAc
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so104464095e9.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 00:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796115048; x=1796719848; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EQQVIsXoZjdMoppybxKWlpdQdK4p3rUkQZgljsGM/Zw=;
        b=JGZMxHAckJDgAEPDeLDAUYzr/eJhJP47ZO4o8dBxXscWByX7OneJFbYjBlNNP1ns2O
         Ylq7ONdWfnbIMY4pJ+9H+0EzW86wWNILsW0phr6zd3v2BrI1KIOEGlZSdwQzwErkcPNA
         kNm165q8W45RBpX0+iPz2z/SooSm1kPxL9rWxkb8i80ts8ExAaIoyMcXvxzHSH08IJSa
         MBJLJC85QpcT//NHdpipajmjAmqWjoVqBsUCf5IxGru92B+A6ntITKT2PEMHd5ySoZ5J
         8dQXQBsSa6slX+uglGiVlbmuSV+ZsEmjXesPCd+ryNz/2izzXMC9BqnQp2BKQV/2y4JU
         4WFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115048; x=1796719848;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EQQVIsXoZjdMoppybxKWlpdQdK4p3rUkQZgljsGM/Zw=;
        b=Am7SXO53hMZJ/1be8KiMhv8emOC0BuLIoOmHuFPQ83D7D4jBCyYwLxX9KEopUpV5c1
         rVAYoMzxc0jxaet1EHguxx3Pc7iQiMcqjzFUI6W6RGNkjmL/WtWecwqAejOYThKb7AaU
         GtraQawQcSsemdUJBNYyk1wzd3Pr14Xdj73lGc6lUFSn2GSK39DQdTi4JYZiubKuSuaD
         WdV2vqv0GgP31y4Tz9XgqUomNePAHmLBm6GVG564YbKxLeVnqjhciLa9SlMlKI4GLMo7
         7VbJdISBbAp1BiA00nYb/+kd5jc4sW55My/jpOs/84eMfrS+hDDEIWEE1S4m/aqX+Qsq
         eTGA==
X-Forwarded-Encrypted: i=1; AL+hErHjWlFLwat57Bda/re6GvwQRwSnmZOZ/MgC02n8CCWkk8+64VdXocW1Pclb8YwTgCOzkiW3tEq/NBQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AHnoHiCQHQV1JhSifyHm34nrGfrYTdJQaxLGVt9Uxr1T0EN6B
	MUbxHiWeRQ/FPseTWQjkRXgEbmp4vsXgNgogh2a9aCOV6jEyqXhc/v01ztqbbej7vU8=
X-Gm-Gg: AZFdTZdqZPAN0qplZXTnELHYxiVWEbj86AVy4JznPFshbCUZfuIF/ksVHSyUSVDsJ+C
	vajEC5T54CXmPf/d8BECKmOqdzF5wtU60d4orSEa5eOn9lPIdB6K/y5lRvGeZE+cLV7Fx0/wFmT
	PZ0rNki62KcOJ8riJwxsVXLQPhsIwSNYi2CgHa1PvXthPPPLkzCROAYTvDC48ObK0uJi9DiJ5F7
	JmC6YWOH8KRjDNZOPEpCf4zFPC+zO98i/MfqvUxUGkAnI5Nbp84kGG7VQXQW27s0/ZhpZUltidU
	IbTqVdxfwWv2TLNqG3WCVDNKRRkxtcw7tiy3H9zgeIwVnlk9iEd7aDyCXPvt26l4OeBo45TuFpY
	dSF6iD1t8BUxGTUal3BP/vkyZX67EeFH2o6WHonG7FuckrXNqHoyt6ZeCRmLVlbjozM+f+aj3Eq
	YyDb3Xlm1LXNnhBagsHD6dkhIU8LzTcJLj5Iw9olZxHDqY6gQq7XYfmIsviGn8SSiqEOygQtklx
	9ZqCH14T/qaGrZ19RAruV1Ey3tk8PAjp+NKFBOSsuok6qlxTIqfbeC+JgafsQiXbT34rJooW19/
	yN0gOfCvB/+OH5cZp0rE2IAzXVVrz4LnI3eji2Ehuwr6Jvdv2fo=
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id 5b1f17b1804b1-4bb888147b7mr727481195e9.14.1796115048485;
        Tue, 01 Dec 2026 00:50:48 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ca120cbee5sm2139663f8f.32.2026.12.01.00.50.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:50:48 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v3 0/3] usb: typec: qcom-pmic-typec: properly tear down
 port on remove and shutdown
Date: Tue, 01 Dec 2026 09:50:44 +0100
Message-Id: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGSKDmsC/4WNQQ7CIBREr9Kw9hvAgMGV9zAuKP20GFsqINE0v
 bu0bnRhXL7MzJuJRAwOIzlUEwmYXXR+KLDbVMR0emgRXFOYcMolY5xC8qMzkMzYw834Hqx7YAS
 jDDKUwog9JWU7BlyDMj2d3xzv9QVNWmRLo3Mx+fBcjzNbev8+MgMKSjPBraLS1vp4dYMOfutDS
 5aTzD814peGF4202KDSUllpvzTzPL8AwchvCBQBAAA=
X-Change-ID: 20261120-topic-tcpm-qcom-fixes-c9ce1e65c570
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Guenter Roeck <linux@roeck-us.net>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1999;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Sk5swZYm9y4vWIb5ZylUgy8J+xD/snQrY4oECpH/rs4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDopmXPDNsU1xkYICHAAifZdOzJXwHL+978/pkqAI
 vpq7dLKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw6KZgAKCRB33NvayMhJ0ThlD/
 0X2NvtR0LiRoNj6Q2vu2pqPzKM+U6E9jc8mopfFXAJJ5bj1TMTtGSaNGbHF6YwRYY/exWjX5z1t5/1
 MEyamaom6fCg75Bxujth6iPpsYmqJHpTbQTIuoI7VQNHVIL18xJFCBOPoPzwEUEAWqRcX64UqUB+Ge
 FH52uzkJO3KbNsAs90xObFdOVyZ7DQNdMI+AkWHhdY+gGFRGdPkc9UcGjW02WIRqthYahYCB8gphgM
 v5tU0u+rjPOeqtNiODWOUe4fVXK+HGD7OZxY6rVtbRjtmuKBcyui+dt1tpcMmRX1/S6ew8WIPOZo5v
 Cx1FpX3lTR6h+D2mTeqdv2R/GSMQIC0jZyyygDGt6pu1fhF7S+PilST7pzi7NPjp4a4LLgAlPZegJJ
 csxj8rUP9ITc4xVC4wtZXVPSi5HPJegkxWQv/VJNAucjXNfwrPNHpgyll9Y/tguD5LgVPJWoaGQy/l
 WIvUJeTMWD0NtcFPy4fpmo/co/nntJW45U/YRjYyJkxKG6/o09zeE+Iq4O4OEJjXhlUSFNJPhUzIcK
 9cxe0i7HqSz8sQNSl2bhmhajiL/ZF88Bw5M64AMeffl6Mtld/FQ9f+vdxjm12uslPyyljx4Dhiayj+
 Q06G/qu31nE86l+8hs1jWGzZE7xDLGOThT3s/PNFbnJsaYX9zoHcVsrb7PUg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The current driver doesn't leave the port in the same
state as found when probing, and leaves the port enabled
on system shutdown.

Loosely depends on [1].

[1] https://lore.kernel.org/all/20261125-topic-tcpm-core-fixes-v2-0-aede2a3471f4@linaro.org/

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v3:
- Squash patch 3 in patch 2
- Move patch 4 as patch 2 and move patch 2 as last patch
- Call qcom_pmic_typec_port_disable() from qcom_pmic_typec_port_probe() with the proper teardown sequencer
- Link to v2: https://patch.msgid.link/20261125-topic-tcpm-qcom-fixes-v2-0-6fede9a69f6f@linaro.org

Changes in v2:
- Add Fixes and review tags
- Also disable on remove
- New patch: switch to SNK_ONLY before DISABLE when disabling port
- New patch: detach the port on probe
- Link to v1: https://patch.msgid.link/20261120-topic-tcpm-qcom-fixes-v1-0-9a152f906fba@linaro.org

To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Guenter Roeck <linux@roeck-us.net>
To: Casey Connolly <casey.connolly@linaro.org>
To: Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-usb@vger.kernel.org

---
Neil Armstrong (3):
      usb: typec: qcom-pmic-typec: pdphy: disable the PD PHY on stop
      usb: typec: qcom-pmic-typec: detach the port on probe
      usb: typec: qcom-pmic-typec: detach the port on shutdown

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 12 +++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  1 +
 .../usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c    |  2 +-
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 30 ++++++++++++++++++++++
 4 files changed, 44 insertions(+), 1 deletion(-)
---
base-commit: 3dd8c790a7b7027abdd568e36db5e82ffaea7c77
change-id: 20261120-topic-tcpm-qcom-fixes-c9ce1e65c570

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

