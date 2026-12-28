Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447405;
	b=1bBYPY01CuIU7mBZChXgLTlzKdIfF+jdHxCSOUYBk3QQWD3ImZhQYVTjkD9UMTyta3va
	 tvdh9x/1rnHv4tDvLIkdx6aEPY/nV2jwVmcsN9IKZO9wQsdCtFIeavtTl0UfLcxhj7ZB5
	 LpwdgZ4ceV3qJbyYrGvZ5ShFwj7bCYixq+UhS8tWlJSqepsmwv6l9BdqOsf/rWVO58sF+
	 zC8yUAzx8B+szalu6gEShRxITyKGKhiACZf3gbqOtCyEhhPo90KYHXgsDnXDDuGFH3Hyv
	 UBZDwQqRaRDdEfinHlTrj6kx4wRN7zSRQjDXO58VT7ZTbWFpMHWa1RsI6FpHKmKyvKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qI3cGJihGGAYyn0+dyGo2hSUqaTWR7hkQMIZ2gcEcUg=;
	b=RaSKYa6nN8HIFop3hA3+1RzknzLP5Ylf1TSksG1ZKAtvpcAJIQ8vI68V8+tKMtc+Vn7k
	 EbS/Fhp33jEW+78/e/IAK5pRfjkwq82uaPCzI+ledULhTaIfMoOhBzrJJB30VKQG5QMpo
	 jd9y3zbxdikBw7PJOeaCMTtGLx9MOitB3BAQQurL95vzcU4pRYbzvwZcThoZoN7Y/713j
	 aJy9hDbF6gOlbskifGO0UWwc4u4XHdO8yUnzT9voQKAGQjlO8oHRqXtQZ928AKjbRCCSq
	 BjHicWflbnlrnTi8gh/yjW7Gc9mykbs8i44sQjPGW+IODLGbEnldNmI8Tvltbc9fIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXgNYZy7;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA8A606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA8A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXgNYZy7
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559930c761so633238866b.2
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447403; x=1799052203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qI3cGJihGGAYyn0+dyGo2hSUqaTWR7hkQMIZ2gcEcUg=;
        b=EXgNYZy7DAQZqDXyYmhn9k1xTCZLwAiOSzTs/rScg6L1FQmj+GuXldFQwLHUDqyMKO
         j9g0AL7CDf25yDEMzjWTYwDE2GhhdZUK7KHjlJMgKnM9fEs0Z9XYacRN2vOiQkQU/zFh
         YIa0nBKbQwuqkqAhzJul5O/Cfste/75sXkb+TmG1PdIwS+ZVr9fo5TgLBVKAKhUrirue
         T3uyZzjYYiN4zyAXMn0mEbcu5Py4hz8XvhKr0xwv78pmDeaX3f37Rz/xPEDu8mdbBhT9
         Kfs7HNAZ5EwhxyeB4iA+A20ejLSL7zC8yaHm81B8kqC6enrzOGC4UyAOr/CFlG8npj/P
         ssow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447403; x=1799052203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qI3cGJihGGAYyn0+dyGo2hSUqaTWR7hkQMIZ2gcEcUg=;
        b=OhC0cF/z/QSJBuK994pK/lzfahvvFjb9vlCPgE/3AElR3Ub5q3ceskHdkawVy4YRXa
         /gE3Az26z0cwHSg0iG9v9DQ5aQyrqSJV4xNOiREKsvNO7loH21P8pVMaIp5r9ElhZkzi
         4NRzHhSVGuhJ1O0lod6URBT8uQwC3TMU3taEljF3eH4KMByOeInD4Izsk1m9DN/XsBGg
         t+N6a3Htp+/YVjUzyR5PAmL30gLWPy+0YotsIIkc3QDLl0uF8rEPCP1NKabVxTJEL0X3
         wcxPO0rgGJGuLwL5bBbrFUCqdiXu56vkmhACpy5Pk4gDJ09Wzk58Uc9Q9mqXej8S/Hd6
         dhDw==
X-Forwarded-Encrypted: i=1; AL+hErFXPErZFkIuLpjSyUztQr9FKKUregpML++VZX1yfGyEKmNf6JeJoVkxL+jx837ohKzSkToIdLpCaTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwSs60zx2/DtR6yG5VQzgI0MKT0xXppGlhFCRxFCnbsaYu2bgL
	/LYmVTw5km1VVQpL4pZQPEWLKB3VimBNWDAwq5iFBEgHCZKGaE2Gcrwd
X-Gm-Gg: AZFdTZfoVK5sz2UYm24VIl+JHgJ/yc1BhPfVL+9+hHp1zzeAL3m5uP9NvKxTsNyBRvN
	v4mrXx6XSNb27IXgIoVwXKN0AbRWgJl1We3v5ARxqj4u8SGivg9H43HMoC5MimjfZ03zBmoN/aQ
	suq9dIgRz9Mfj+2v+aoWX/6etJUVPK4l57BjEidGIOnGCPFMb8ADontaKMKzGUvHPnaTAcI+ZbD
	Y1H4cB9SF6g1i3Q+hDbxUvIAe4cV9Esz9WsTxW4DTJc/2TqjIoYdXFdke/kg5uFY4zsRdHsLPBv
	Sh/FH2meZu7ONfvm4tzKLdWsiD1tiIz3nq+Pkcb9QG5h1flMPH8Gff3WVKAodeQcEHRcrAaN2ep
	P+iKlLlCyQD4rBi8yN65UVYf6F/ssEydUmwPaBVJ7kAfbM8WAPzTcVKG4nC8sTl+CRYdNVZ263+
	ZYwa39DSxEHGUzWYzu7r3I3RPPJXIGT1ZMFKt6LaMi0+BTEWsalB1Pm/3vx8NFrnRYZDfLiJRQW
	zRZB9vjoQeMzDA+kfPP7RZWBZzschZQHutWXYNJwiFBC8otUeLuW0cPRIbY7+8kcZphCk4Jqa33
	qLcuY8xIgiOWScncjwjy8RoXIa+pSDV3IRJOs9CtjeWaubtpHpt2KQQYdgCK3rBkbZm5oXdtseq
	lFdSXow==
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr1080141166b.0.1798447403086;
        Mon, 28 Dec 2026 00:43:23 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm731712066b.60.2026.12.28.00.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:22 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v3 0/2] usb: typec: qcom-pmic-typec: rely on the hardware CC debounce
Date: Mon, 28 Dec 2026 13:43:16 +0500
Message-ID: <20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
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

After I unplug a charger from a USB-C hub, my Xiaomi Pad 6 sometimes
waits for VBUS instead of powering the hub. The driver uses a 2 ms
software timer to decide when CC is valid, but the PM8150B can still be
debouncing.

The first patch checks TYPEC_DEBOUNCE_DONE in get_cc(). The second
removes the timer and its flag, as Bryan suggested.

I tested both on 7.3.8 together with my Hard Reset and wakeup series.
The tablet powered the hub at boot and after replugs in both
orientations. It powered the hub again after I unplugged the charger
from it. I didn't hit the -EBUSY path. On linux-next I only built it.

Changes since v2:
- 1/2: No change.
- 2/2: New. Remove the software debounce (Bryan O'Donoghue).
- The series now applies before the Hard Reset and wakeup series.

v2: https://lore.kernel.org/r/20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com
