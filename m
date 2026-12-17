Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491925;
	b=OoJB/pbyaFDNw594bZauyYdeKLN0KOoQlh+eDqwCLUReFCANe84seDNj0WolTjQJJk1u
	 KidTirX0LVaeto/RujJtmpukHC6K4Dc1rJ4BLTHfwuMWhrAVslTL3VKm8Cr1E9aogqO5f
	 l2tGvjs7RkL7T4DAZjKxNqzw6LLz0J1+qC7C+fhgyJqcCEhwiGD4vwDikEql2F7OfpRkc
	 K5gZCE7XVr6MoDP+oLCbcNTb1fdWV0sHw4oMLP1P+Xu6UM2LWty9cSwPoNTYMYczQvNwT
	 vhGAYYTtpBj2pdb7Y7IhVNkdXGy/hssnVhKs9chEQHs4juJdaOIgaSDP/4im98cQ6mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
	b=kTclKivIiqlcNw3Yaipg+Ya/SPXoHEqTydbmDZ2XVf2a2yWH+l+DXDwx3GLZ2KkvbUqG
	 ivnMg3jZsYE9cZMHcqbCnbmq49XEsJ5DzDL3C2jWUUGjVxW+5wIeiKU4GnQs8pO0Y/cj9
	 S792KXz8pxKZEkM0K1BmRHJ7CFOTNsxoJdXU8eiRdzOcPB9qUdAfKE7ERCDoWUZvCLnOu
	 JpJKD2VcdEPBq9igs7K1ji93uzRnA/MFixqKoo/rYSTKJ3Eg643F502Xyqwp5rghPPXzN
	 mt9+ZABFQOv0neVdeoEieL0F6qFOmfTRL8U8GpJYJhAscahr0ruObUgRLlAzivkS23A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dH6nv5gB;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A670606A32C
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 07:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A670606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dH6nv5gB
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921365696d9so2402796d6.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 23:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491923; x=1798096723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
        b=dH6nv5gBYN00fssmYJKhu+TevV4ZJ9MQiJhDrNFJI0Wgo8aN3c2W95OVba+t/UtVFa
         ElCUa5lCjsx34Qa4UnYDhVlvFdVkAXd6czWiWRzqZmrQ1pJNnjBWDJmu9+wbucB4KeTq
         a7/XJs06/e9L5O1zJzyd8BX8Zt1kVk7Wcl4/tkBH5Qan11piDDtZ5Qac61TpOCZcFmaT
         DEAESUzbTx+hTjvBL70UmH+dZpq0mpL/Gtt/aVTsr4MjWoT6vPxKqdA+2PHQ20MmUPZh
         +gK1C5ujj9SJil5JB5LyiV2zofmwTwyLjvKZGd/GAmfgfT7bW+j1bwXjyBhQqH2MyG8q
         veYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491923; x=1798096723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
        b=HOXIJdigAGjf6HO75hg8PxYh6jR8363MKyWhKUjFfKVG3YH1GMnLgvHfd/Y4NZpXf1
         EUe3wHSTEXqBKCmQEKKWh2Uk8jcgWCbyBnwp7cyEWoybcqcycr+YTElkcKM0FRTmu+5p
         F1rfyu+Q3bSEDuixxF7oa1CHEJtum86/FDwON8vkWHO1KZr8wVPIUU3l9uBxn8t1zSqo
         nexQwCTw7RAtGd2Ei4+8QHlaSc7HSOzWTT+rau613Qet0DbD5gYNq0lqV2w1jD0K3fCs
         Gw8Pf+ksf0cf6lgO+0y1eCB2rt3pJFgFKZYWIelGiDRA8RQ9cPDGH9GimL4N8FNRU1NM
         ezKA==
X-Forwarded-Encrypted: i=1; AL+hErHYOkUtuBE9WGcGKXM9pDg2Buv6BT1rKg09RbcXCODECWhe6OxERVxJhWiz8vELXblWau1oNftFvic=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXj5qcxI5LNrjepKqpGyvVMfOg7O1+NtKwiCwgfNH665QLanjY
	MmhVizr5qoLd7I4BPOqhSLdkcWM/+DI0VvW3YB4BYzDNof4kpJeDX3Vo
X-Gm-Gg: AZFdTZddRmmThSK+JyU+JHTseWxbTbWVMrfp39M24spszsKveJ2HmI9/rpdUh+eDCLX
	NoSV8VTtOL9afPV0UfVcsaqwDF+d16Ri6c6FL+ro9bM73ggfDBt8z1CSN7VM1+mNdJomBHYLnzi
	oFnfKneAleEb8hbpxp4bYvofbnLlWbQi0Q1A1MgP0+UGAm1zr7QQLpuWZMalf/o0Kh2I71luz12
	a2FY9IQUVw10Ke+3dIXo865/qzp/B62r5wB4MEnGGwzvQiWHSz7NmfzlP7WN2e/qUK0qzcJuVJF
	p7F8k3rVOh4aBc9Y8dplOi+vtFRu/mHHgO0u/3Zqw2nKPRrPkMIC4gbgz4UNOHkGqxDx5lrnYgY
	IOluQQMgD02ejnhTdfFmu3zKCJatJiZGTMBtDwEkp8ZURhIgzbdG1MMWpDhM6eYx2OmM71v942k
	gdB9A/mvzddzOUP9ADW+ZuS+Lux3kE7BFSfCp/RZIRZEsNSHBaItCPxDzsSdu78oXt/VKIspI7N
	pLny1hgm+KtzwNE7rqoC7rxUb55FqqJgN9hEcqZg9sfjXIOr62JltKXhcG68iBEMV3QW0an37FZ
	MzcP5bM/qFB4Gh2KqIwPGPSPtAyxp/hSq6ZwBFM2GY9PQ0wbQiiP7gc8X6VTiVJQVIKAS7mPk3W
	zM5eruOs=
X-Received: by 2002:a05:6214:434a:b0:921:1e1e:6b35 with SMTP id 6a1803df08f44-924532ceeebmr17717216d6.4.1797491923496;
        Wed, 16 Dec 2026 23:18:43 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm38094386d6.15.2026.12.16.23.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:18:43 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	dri-devel@lists.freedesktop.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/9] drm: handle IRQ_HPD events correctly
Date: Thu, 17 Dec 2026 12:18:32 +0500
Message-ID: <20261217071832.28308-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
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

I tested patches 1-7 on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8,
together with Yongxing Mou's "drm/msm/dp: skip sink requests while
the mainlink clocks are off". DisplayPort goes through a USB-C hub.
The port is driven by TCPM and the typec DisplayPort altmode driver,
not pmic_glink.

The test was to pull the charger out of the hub. The hub dropped VBUS
and the tablet took over as source. Shortly after, the hub sent
Attention with IRQ_HPD, and msm_dp read a link status with clock
recovery and channel EQ lost.

Without the series, msm_dp only ran the plug path for a sink it
already had, and the monitor stayed black until a modeset. With
patches 1-7, msm_dp_irq_hpd_handle() retrained the link about two
seconds after VBUS dropped and the picture came back by itself,
3 of 3 times. Hotplugging the hub with the charger in it also worked.

Booting with the monitor attached also showed a picture (1 of 1).

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # 1-7, SM8250, TCPM DP altmode
