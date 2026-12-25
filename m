Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231921;
	b=Qz0DUHFHdDlcorCtCCrh//8bNUlW9YZ4MaEW70vk1r9oFennbjjSlRW1d8FTyYFJ8EmB
	 RtX6fXcGTagdS2zWX63v5tZdL2Mw2z79924EbR60oC47or7sGLrcigphsyPE6vp8rV30t
	 DnRWx5tHF23+0rBLaqBj2spEeROCDDYQgnX317cSLzma9AnrTPvCu20ZAprNrHG9kvHLl
	 zV0XAZiU0oWQx4f91oVuqACxhMvCqo78AUI7Kkff7UQqJQ5ml2qQxBBS5CYLCNMxff+Xc
	 VCnEzaRC6IuqcuV5+Oc8Bn395fQXN7XR7p4DXPWX8hjTUfsknK88Qh/A5zSQdn66Jww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=T2VjhNqcENMbFM122iMOviOIqEDMgE1zOU+RU2QZPcs=;
	b=oHV/kkQLjkVTstwGKRNqywsdzy+3zcGC93WCWtQGVyq2E1iXjVRwvnob0vMvppkrnj/0
	 HdrQxuTDTK3LQNGTv/uZnSL5NxbKROhrWsd91TRXrUoGz3jnvl/LYort4k95/0kiuRo1k
	 +k6Et5jmtQp/GFv/TLiWv+miEAOi8sg2CrtzhgJOtFCDM8AXwOkX+VRJ5Yf4Rn+s/KEiu
	 W/zQj/dONNALbNaCiEujsx95pNIHoDg3dQizblCIUWuwDSEF/Q35c++jaFAGvOkOrgRdZ
	 eRYj55E2TkAdX8X54NEMKUb/tvSX+9ZCCn/Z6RU6dzqza1HqRl5mvbkvhQ7b3QGs5Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ5qniP2;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9EC606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ5qniP2
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso1247670a91.3
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231920; x=1798836720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T2VjhNqcENMbFM122iMOviOIqEDMgE1zOU+RU2QZPcs=;
        b=tJ5qniP2jgFJ4KMZnVOL57386AD46eRHGLKbX4Dui3uYm2I2+RT+sk/4iVDdoAqAX7
         eeQQ+VWbZmUkUaGbHgS8yW4kwCOBa6DQxo28Ywh3uIYFNSR6Q7owawtx9GMmaTb+pWQ2
         NMLmgq+5l/Z0Pji6pxXBX/Zq75OgTcY3cGbb/BeJBgkQKxHo4z+nPwaKRJdD/j88U7YR
         tGXf8WYeK7BKh3bsEf2vt96M6MZf9BQhx57Kocz+JZz9nzaIeM6Ir1TmGo5juYdzi6d7
         6OI74+XapjywHxstuLJuWPiSnM//ch+lPRLLynbBKcUWM8CYOWrQumn/6DNl2d4GXKZd
         Og0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231920; x=1798836720;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2VjhNqcENMbFM122iMOviOIqEDMgE1zOU+RU2QZPcs=;
        b=VASNuBv5WuTuQRlIVVqyJBQwyiZnQ9Fx+HelaX6CPkbamSUrBJOANEgjfZ5A389Iyf
         1a/rm+fQ1MePuMjwXpsghCoX3W6z96CcL+s4kT5HNVzPIas1gZ/y57kWUePIvDiHRM5L
         Nl+H0wUwlMnUK18yTdJ9SyqOp41KOjxoIMK+R+wynhO5CS7TQFWvRiXhwG4DQdz1O3KI
         fW7AzC9VA0qAzUW6XUDIoBZM8/63t22OwfN6dNrob0kExOfePn0wbrR8WCjs5PzhKR0C
         iGm04CImgwIjCDeO/XgG3UBgJ7Td8iCEFeGMOf6NO3KFkzxgMn02aCm4QsbkPeGxCJ02
         HI6g==
X-Gm-Message-State: AB4q+uH+TjfdlC1ZEox/CY5GE5DJpE5iIjsDketlfq/D7Bhza2zvX6Oj
	kDGBoN0pbaEXdk1WSCjUHZyGpcDaJxTtYmwPrn3kJXCareA5nuV2ebc=
X-Gm-Gg: AZFdTZfkuyC0WCZPdhTyJcghK7eFHSan3/GuRKD0BoRaoNj/uAzujr1tIQrYBl14lzC
	mZwgtxISI6zJ+7k04lXczAx6Dxaj5o+nTGMz8llmwbeRmU+RKEvK3v09IN4jdC1jv1vPHEJRS/s
	8LjajxlOJOnQT9I0OQHuwYWkyGKxuDsUZQyiWlWkO7OXQSkf5kSIU3HlmjaIK9T393jhRq1kmYo
	Nn4wqq3zCL+ZhJgSryiyr/5bsbu5GYYddG88o+83O5NzT1vRS4DVmFUzouxpJt9k6NU90uzxp7z
	dTk+7bv1R2dx8RzZU7l9NhCy+k6hGuQ4tVh4PQcR10SJqVX31CJ6WcvzttXow/dtDfA2mxNjq4E
	dIEJXYCmNgBQ4PzPJx0QEsVGBgsN1Z/Na8cJqObUKKD1ovv2Uq+ST/oePWJbbTxxNWz3e5Tmwhq
	2/MTamAQBHqD1Tgd5Wpfnc9nv2C5U2HPQgeUlnvtgpU+OleY/xG/cJvYFxnZyZWcbnSptNj/QuG
	ljxCSGDBIUtzSqAS5I78QRs4KkmEL1YKSCWz5barKa4XmC9xFEx9JJ9RphKC0OZhtDuo57DqnQc
	j+oVQsunUZxFe3QtFRUx0FYho+9lg6Asi3WPolcmRb6mPYCXedH8brvDEOg2uGd+gNNo
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr10952010a91.41.1798231919936;
        Fri, 25 Dec 2026 12:51:59 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm2908001a91.7.2026.12.25.12.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:51:59 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] usb: gadget: f_tcm: detach the tpg before freeing it on rmdir
Date: Fri, 25 Dec 2026 22:51:59 +0200
Message-ID: <1798231919.8118-1-zeroxjacks@gmail.com>
In-Reply-To: <sashiko-outbox-288440@kernel.org>
References: <1798221552.1609-1-zeroxjacks@gmail.com> <1798223150.9685-1-zeroxjacks@gmail.com> <1798228673.3800-2-zeroxjacks@gmail.com> <sashiko-outbox-288440@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right, and my previous reply only covered the configfs instance.

The legacy g_target module installs its own callbacks (tcm_usb_gadget.c:150-151),
so on that path usbg_detach() is usb_composite_unregister() and reaches
usb_gadget_unregister_driver() -> driver_unregister(), which has no
"already unbound" test.  unregister_gadget() returns -ENODEV once udc_name
is clear (configfs.c:256); driver_unregister() only rejects a driver that
never registered, by testing drv->p (drivers/base/driver.c:197), and drv->p
still points at the freed driver_private after the first unregister
(bus_remove_driver(), drivers/base/bus.c:889, driver_release() at :134).
So enable, then disable, then rmdir on that path would unregister the
composite driver twice and walk the freed structure.

v4 detaches only when the tpg is still connected, with READ_ONCE() on the
flag.  The commit message says why the read is safe: configfs_rmdir() holds
frag->frag_sem for write while the enable store takes it for read, so no
store is in flight when the drop runs, and the flag is otherwise written
only in usbg_enable_tpg().

The configfs instance is unchanged in behaviour: there the callback is
f_tcm's own and unregister_gadget() already makes the second call a no-op,
so the flag check only skips a call that would have returned -ENODEV.

