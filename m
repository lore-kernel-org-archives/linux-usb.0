Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032252;
	b=URoWd0KQPjgmn3Ngc7Yc3cTPOEupTvUMJEJ6wqGt6FoH+6iLk1rdJ8E058BULH2ZqCsB
	 0Lvrbw1f8Jub8ORKFdoH344/HxHXGlC7CJ6tm4TnXrMgKAW8DC8OguOIjCaT6P61NUXvH
	 WBXc5nTfcGjx5iVS3LVUL9pc9GbY4L+9PpcDojWO6Ncw2x5GmbLWPPaHz5hXjEMWgX7E/
	 uTkyevISBwt7YecuOv1355vzSyqlAGMj+Nu96pmCDo/Zj8XqUILlJWp1enuSvH3CNYwNi
	 XEoDXSey8WMSGLuQYs8ufbrVroTIQrK5+rU95/i/ow2DTtuJd3pmMqg42Co4+PD1ETA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
	b=buXPLq9INU6oxvPv70T/WhLdwU4p731eGMnXhVoGcqWM3A73dgdt71nwTrEwg3Whalds
	 Jir8EBKeLGoHL01pfeeBvIP31OOLqFu2a/hE8f+SzPgyWcbV+6UvSb9InY8YWe86a3VKC
	 EqAru46h0/Uaax9vX+XiBzXBFO4WSV7Pvaos6R1O5WfbuXMDzs8DS0shhE480MfgI8c1W
	 nB0G6x/rIGcr3JshXN+/69pidbyyGgI+dfvSXaUM5rL6HsXEks2ChxQ+ELXB2JkAvEgod
	 a9nSgy6NGaYvc08Jifjwrc4ak+iY9lCNndHkQUWIZT8GgXBkasnbtI5PQq0f3PPVY1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvsT7Tcu;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEB7606A6B8
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 09:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEB7606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvsT7Tcu
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386cf1041cdso9074946eec.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 01:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032251; x=1796637051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=nvsT7TcuGaEwNeeJkgt2stoPae8Rl/+Nw5kHVNuZoPhoHI+8wJRh+CNbLUePajuLk+
         V5LRnvNjZUw/HMpFS3RzI/XuAYVY8s1HM7Dj8yh/ql4FQ5sOrmG5+lMAAezgwsANiQYL
         CzLQeP80EmGlHtAKQFBgK1H/dWn0diF/2cu2akghmjQlOYx6B1JxrjvBUPbfLQfsJYMm
         V8WzHT3PmcmxtmWc+iZ9VKjK3U0ug7vswFByyCHq41nnGWhLmSbR1/C305PZtnc392Aa
         2X4rkeSWNe5uy2JeBl3xDdtY0MRnAQolD+Y3MIV+9INCHfb11cmWWmHkNDYk+69jvLa/
         Bkog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032251; x=1796637051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
        b=yC/J3NQV1ZwCBecIMZaaOJvWD/TvBWf0Iea97q9obBZsWYh7m/6tmvdDVuXxIVWUow
         BMtfr/+nc5YXhEs6ea2CflGnOfqIS4BlhhV7eb+sf24V4iTec0VNrHq9jkoKM2jMZIGk
         k1O/nsYpElIbpIWieEp+8j6ymfNe1BNu/on1w5+ZZC58qR5LXqoiuYynO9QCYyeGlF6J
         ytgsGx1dkD25/WMOtiBVIOQwdnl8FN91+0N3QrDtKi15xcsl+F1RGKK8duy6av2wCdR/
         pPtGrzftz1W2bcM/9xScYlU5QfB3D9K/3bJ3NsUM9osZB8GE1KW5tU3Cw045z9Dt2aZq
         5TtQ==
X-Forwarded-Encrypted: i=1; AL+hErGJatxCaZlUyUJrqzlaM/1hOYIZKxFOSSAaZDV8SHP7cR6ik2KotpWNy3m/7rnMdHPYjNS6lYfXa3o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+SwcsyGb5jmYSOfuvzAEgu1UxMyMdaPo4j6emNshJhJYmUWSN
	NKsn70X8aULlkmd7jQkHzGMcU4h5OeQ8QRaPZoZQMTCT3rn6RrMoLY5tsMXbMsM=
X-Gm-Gg: AZFdTZeRMzm4A7is03/uf75AjMBHZ/8n7/Gady0+NzC7eXmzHrXd5bIzVSH7KY3n430
	wLwrywbebeJowkEJXQkbCt/zRQWymVCVuIzdeQyf7SvHaIw8in+Gx4PW1+JIfhisj0alPxglf/5
	5+l3RXsOxhC9sAdiisCksz7xTSnNGnUxltDPSYZBAmUbkiND88a9YViT+7cvJQn365kDGWHohmK
	rgsKHuLmQzR7E+/zaZUw2cNnWuYQ1UioPojNBIZ4CbAhr8MmABuI5g1gXfOeedaNNetDAGknzXh
	r5XvFi0zDbuCpIuS3Qvr+/xNaWo034sIoZbpDi/ixyzhWD4I1OFcVI3c+/oZA9VNDjnt38nDAyM
	TUjmicWFK87qGAjC8gbOdtIRmomUV+hzzt/RPlLhPsC0OHNjaI8iYXXYeFGmHADlMAPCqh9XP25
	I+FLZyHyVXvl5mp8G5wKCTGz/5QAwAhiarg4VqkBi7RM/y+reHx6IEwoILWuAl7kDTopkihr02L
	MoqKdUMEqNTW0CdgJSDpXuax5CHchdHO0gTf851sDgnIJT0/ruA26Oh6wrJA0lld95+Xb4oAQNS
	vRHFhT7CNMZK+LCPXZXu25UjxDuh0xq83VrSV3KXFrnttNq/oOdXXVCnPUMuwumG
X-Received: by 2002:a05:7300:ce11:b0:361:167c:2364 with SMTP id 5a478bee46e88-3856f148c9emr34495936eec.8.1796032250725;
        Mon, 30 Nov 2026 01:50:50 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.64.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm41157859eec.2.2026.11.30.01.50.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:50:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: atharvatiwarilinuxdev@gmail.com
Cc: gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usb: acpi: Get correct location data for Apple macs
Date: Mon, 30 Nov 2026 04:50:44 -0500
Message-ID: <20261130095044.1504-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123062519.11531-1-atharvatiwarilinuxdev@gmail.com>
References: <20261123062519.11531-1-atharvatiwarilinuxdev@gmail.com>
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

Hi,

Can I get an update on this, please?

Thanks,
Atharva
