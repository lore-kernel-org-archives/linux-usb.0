Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040318;
	b=ymldsnKybxJyznKPiqf6HP12yqcTArjCb+fKnNawCCGw83X1TW/clsU4MuNGuW6pnsde
	 /R8ABh8zQtrp4ghhKT/0nRfS66T43NPEcD9lE6BKWGwmNptutVDVTKwqyOEnlJylWqIAs
	 9MEvJx0EgXPxtj9nI5s6rUKErMu7biz0Cgf6OsLscuvfUxn1kH4RFs2M7UlUROsmR8tYH
	 PWEMSWEhwDv/h35DBs1xFiW9VJjxldH+VzPDRqaBeJ7SvxIbAvitj28j8aki1GKCYUKZd
	 GNezRjPha4wxAkg/x/CV89Mhr6p3hfk+UzZYVA3BmKn986qMcR5/VGcQTVCRjP6CrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TQx+M6UFg6SdxEXfFruo4L9caEjoQHVKx1Xb541gZBQ=;
	b=HXjdnPc7NEuJ+FPcpQ85jcbi5XrxvAmdKjkU0AQjow1oiI+k9IEoEYP+SAYe0RicJVaF
	 Tw7EC47q3fPHnJ60M9JYgGBuPIpMrBUTm4GxEdb+tVlmFzGAKy/GlImzgMIXqifaWgelK
	 L0cUwDdAesAR5DK8I42WeKAZGvChwZi+h5+Piih3Ta04kHhmDse9CVMyen4kMsc1XzCoZ
	 M+9jjB8zP3QO9r8zhkUsLLg5jbsXNDBFB3z3sdrmTsob+iyZR4xlZiRyiD+gYjH+D9XMD
	 G8JCOeI66MBWzU6dlE2A8R//5b2cLRiOaTBGNExYb+GUEyZNr74NtfrWUZqNXe1KfOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOgNOvh9;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2863C606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 12:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2863C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kOgNOvh9
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so3803225c88.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 04:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040317; x=1796645117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TQx+M6UFg6SdxEXfFruo4L9caEjoQHVKx1Xb541gZBQ=;
        b=kOgNOvh9RGkasq9IHcbbhmOjs2mek7tRkWTYchcAUICl1lW7o2cPTZkzODJ9BQQJaY
         86fSQQxiILTp/X1LcAZET76hbbhOtl2/oPrMQIdv0asqEvy5Xy2kUDmCMwEc6PIFr4+i
         bfb8H4OkoZogGXH3wxjlF6Vatf2mHkJmBv+ymbJFXMi6dDYXSBSz31VBAZOS4MOdrdPN
         8BYVdH0XVq5dWzl0P4UnwvPC83B3ru+7vpGKfMsMGJdYwVUZyY8/BxeTCNG96fvTtd//
         2o7UGEthekzbWdRIbXVVEHgNZIenDxtLrUobFw15tw7pZZPKGxjbccunKAywj0ZEiO5Q
         Gh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040317; x=1796645117;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQx+M6UFg6SdxEXfFruo4L9caEjoQHVKx1Xb541gZBQ=;
        b=DqJLy/UuOJP1h+913Ty8979/zkMDjTyddbKXNCAEfmev4WmrtH2nq545WckQ/NXvvI
         XJayilZD4bBXFpZastfuHchspKt6ZAnWe4JcikIrk11hHxSSv7G/DHObmO19YdWMYFPm
         mzsVPZ8Ez45nn6yNXYSUYlzv9XFnZ8WlTQ2cJxMLP2Ca81Im3SC0m+yMr9yklTEisjLd
         JR34RGxHBCHZ8MC4sYpE+DawyTiEFyxJCwW2LrKcxeFHxnQV7rAsVWlH6mTsBAByHTzt
         GOor+jG3U87l1TnnIvgJhEX6Pi4iR7LXwtfF7hllPxuZxEbNNTcJNYBt8515jyHViJih
         7prQ==
X-Forwarded-Encrypted: i=1; AL+hErG6PsAWeEFQSErxmIfkgHKc8rRUqI6kgG0h9zIt81gih9k9HkGlFRi5KyFMqLiDpp0KKkY6/B3no5Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7N3WsJtQ5iTsszdhtzFDZT4fiEkm8Rx1ONg4CS55oj81gWcTO
	gK4dvhqoq648m/2df5dHoKQxgrjFhnOVApj0Q385nQas8Snl0e33PmVF
X-Gm-Gg: AZFdTZdq4DYCGsE8iNSU41S2h0QxLjV2UkS53CKvtwbSMkn+oBToI+l0JUy+kwihBOG
	7o3d8yxi0sbeApJIPLtDvshL02EAa25JcTIAOB8q1KxKage4y+uV5Pz9hylNc3NjytxFChs8A1U
	VO/ok5qmMpScRKRa3vlnLo/sp3zAZ/05PTyEaS6vFzRjtwbIlV+f2Y2SzW4cm0DLWwGFsv1mHuE
	O6aUw4sWGSId/7X4suG20M/GGbVRMLLLoWil+mbGrFzxXnoAOIfdrZn4UORwyHk+ay4kGP7QD9L
	gcmqLRrGbzvkAwScr62QMN5Zl7DjitYUuCpgWgJo+3W99DaFXf6NryB1AzHrbS+r+YoQOjm0cJB
	zUFE0s5uMyFdRUnVzjm8sD6LV7fW9BMcuaDx0Vr6NqDuGweUju2+RFTLYNF5WHXvIPAWrBmQAf/
	jd1vyid/RQ6ZuANhbH73BgDVmAbmk+eCqExUa+GiRZRl+crikkrjLbVraHUM4IUJKRn0K16/ATQ
	mc7hyxzjUjHoA6dMRb9lFSvSUThOsHTL2mkHX1WbIfHkLu5FJAfCztDmunR0+0Id2KYBuYOdXKy
	Lg8BwoLnH18ops24iab8uQZrggO1TYQr06cAOcL+IuAZ+1FEzzmfa1KtmjGgG6Zk1ldf
X-Received: by 2002:a05:7022:3c14:b0:16f:c9db:c5af with SMTP id a92af1059eb24-1b5568a16c2mr27543264c88.11.1796040317062;
        Mon, 30 Nov 2026 04:05:17 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm95149881c88.5.2026.11.30.04.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:05:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: rt1719: unregister the port on probe error
Date: Mon, 30 Nov 2026 19:05:11 +0700
Message-Id: <20261130120511.2139502-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

If rt1719_init_attach_state() or rt1719_irq_init() fails, the probe
error path puts the role switch but never unregisters the typec port,
or a partner that rt1719_init_attach_state() may have registered.

Unregister the partner and the port in the error path.

Fixes: 25d29b980912 ("usb: typec: rt1719: Add support for Richtek RT1719")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/typec/rt1719.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/rt1719.c b/drivers/usb/typec/rt1719.c
index 354ecb25e976..6e1049167188 100644
--- a/drivers/usb/typec/rt1719.c
+++ b/drivers/usb/typec/rt1719.c
@@ -902,13 +902,13 @@ static int rt1719_probe(struct i2c_client *i2c)
 	ret = rt1719_init_attach_state(data);
 	if (ret) {
 		dev_err(&i2c->dev, "Failed to init attach state (%d)\n", ret);
-		goto err_role_put;
+		goto err_unreg_port;
 	}
 
 	ret = rt1719_irq_init(data);
 	if (ret) {
 		dev_err(&i2c->dev, "Failed to init irq\n");
-		goto err_role_put;
+		goto err_unreg_port;
 	}
 
 	fwnode_handle_put(fwnode);
@@ -917,6 +917,9 @@ static int rt1719_probe(struct i2c_client *i2c)
 
 	return 0;
 
+err_unreg_port:
+	typec_unregister_partner(data->partner);
+	typec_unregister_port(data->port);
 err_role_put:
 	usb_role_switch_put(data->role_sw);
 err_fwnode_put:
-- 
2.25.1

