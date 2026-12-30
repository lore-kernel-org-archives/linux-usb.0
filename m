Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670988;
	b=QgMSmFZxEgjGNHMtjHLCjJQd22SVFNxQPnswYzqvhobpGWcn/fKhYl0J5AeyXhPs0viT
	 KK95EjdZo+3icNVTgt6ZzCmqrXvOwkhorn1RjVYdkj1iX+kamlUdjZ6YFgxrw3PXeIG88
	 UHVft8KE0JhGV/uvaMVEVmSC3DD4sZzEufhiufCsR3LrqbJigQApRF4jVt8DPWxAS8rIG
	 +AeE8lfDYGNRWfqm1evQns28L5iZPD99UAq9iKFS5fcsvVpPG0c2HUBmxPwRstkfhuugy
	 58p/ZD4axXlDGsM1kdr1dmstq19+6OkJKMJOrK6GtGdhTDsG6jCEU4cTplEAIjLrA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jdw6s9lCr5JKIXF+LOtXYcaopEeqF4epa05xzT/c+jE=;
	b=Elec0qBWrgk1e5TVEg3tnhdS8w/JW6o6dt/wAxHhtDa849qMO3T+YCaQczlpWv0lTQHS
	 RxOOXAiCjqQ1Op3TCrwsp4sXsK2DJyIgvt+zzKGD46noIPvX2oinZ+45n+dFbkvibTXkl
	 cwHEyv8oGuACiWZlCVyxPrP2IHZDQkqPEuB18gh+mAMZz/u2MGe/9PenjhzExvA05glv5
	 6e16jUNaF8WWUFMsEdP5wuq2SpTBzDnxq5x5pytU0t3Chue+LpxK/Zqd9A7McyJcxdg7y
	 MHE4SAPNWyr3t87kwtqj8gVamR19h1F++LmN+ng5/MlcoeniPhQgLPTUVC6glMp+6rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWUERqcF;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6C2606A68C
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 22:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6C2606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWUERqcF
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86882c3d721so1020597a34.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 14:49:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798670986; x=1799275786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jdw6s9lCr5JKIXF+LOtXYcaopEeqF4epa05xzT/c+jE=;
        b=hWUERqcFgHqljHJKBMYDt4zzeiMqv6upzy5ZyYjMHwCzAlgsOA+uaahjnyobjKkjLj
         zwAf7u50kQouQ7WTQYOcoj9EDxRQqfpznlO8QSSAQ7VMfU3iq8okkFw5/DAy13ve4x5J
         4AgJXuaXTEkTNv8/O3siTkc1xpSoLdvo549GtBhFyiJbZRYn68lnTQ4wh4YeKcNwkCIG
         egoll2dOmGhBE7swF/xXFnuyV7fcnstw2nNKyGhxldZ1kn7M9arHUsCZ4xAKtxOPbaAS
         55GWGxAR69/LqE3zt37nfAFN68w1S4g5ey/x1UTiMtfvtDw/VEsqCwUVI9bZW/KBy1n7
         VOQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670986; x=1799275786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jdw6s9lCr5JKIXF+LOtXYcaopEeqF4epa05xzT/c+jE=;
        b=j64Q5S4gsiSPyHfB6zsixlbOXmSlhsbnZSqYDsh1CI01S357f1xNBgj9w1b0p3K9oe
         0ynzkRZtgPjh2tz4gJWEnvXhJzESh7FpedWy2OKdaHTp1vSN18I4vhOXPuTM/IS59IqB
         yrDONec6s6pCfuA9CfLW0bM1t3K1jdovEEmhNiiVggK77nQuOycPZUaJMYZqDt0jN0GU
         vqOKGvzAyuxz24OWu7Ls80aoJGKAE6ABccdFz0k3vvCKNcv8Rl0Coumt8s4SbQS/KTWw
         x4I8fVLn9lJ05Zj8yrCYejALygdPs8kAT9QEy9/y5GSIc7oJHm8EbveH1/77Torje6Pi
         folA==
X-Gm-Message-State: AB4q+uE4pELeWVF0GoD8CSX1RirXWxQWSXyq/Yo3yZpyDH/YMfIPG54t
	1P16katfUc4j82dfnmOrXEFImZw9Fy7lrk7Y1U4MmsEm5B2sHr/S5nQyoY4YlWXu
X-Gm-Gg: AZFdTZcDw5HkG4PEdGf/U5rCDbZ2yXeg2bFIjs/kmncLyQIhk2yJ8uyAAuU0/XxbDqO
	AS8X4JF31dgxwoGjZ3MOUcGtEkQ+TfQcZlcyPWquMzG214dVCFQhDmGxVpkawE5yRP/IbBVgQCm
	s9keNQkF54O38bPtHwaEGZgRx0lpIQBLikKImBMVZBYaYmmhT0pjM7+q7Y/vll/5Qt27Tfklwaj
	JETumogW20xxdYNpf8yg1KbtFARQ5ryBXxx+2LwSlI4SCvAkt/eh5U/Ybk9+X7N3gAIRZcSWOgT
	D8GCO9DXAaiOOL/bDKb1cTI4Sl5QUE5NJdkyBj22vzi67TaDbJXmKK31bEWiFsRoQFGco9VAY/r
	0n2IFKIkcJtTyIUchSdtq1Uv+9+lil9gukq/T0wsSCZZAcb5s/wbEaYTg1Ywz9s5LANqd+yCBs8
	exnzyOk0+aeKMgxgptyZDR5LHL2nAhFPygY2Z7skeh2302lWGHpbc0Zx1DJ+Jo++9+UGj2PoJOe
	ZBCwH764snZ9AjFxpsuE06klGnQeLN7Ujka8ILnz8g1jxm4f+Juc0dNEdFrdoRgd5byMzWt+ZAc
	3hG4e4bpXHXIUSybsC/GBT+EJr6F1/VbZKrghMcDp0/vuZPlLdva4NEqdHKWvzR4L3DIaWgAicU
	Q8XLYr3npcBRMmJZOM6gx+XnxNDnDY9395QWACDOyrmGWJgGHVeYM8UUyvJmKt6ljyOG6zcYLaC
	AgeaYK22Sje8ZP8nFPEGKydx3rYA==
X-Received: by 2002:a05:6830:3146:b0:868:67a5:36e8 with SMTP id 46e09a7af769-86867a5388amr11477690a34.22.1798670986560;
        Wed, 30 Dec 2026 14:49:46 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-868896c6d8esm1102130a34.20.2026.12.30.14.49.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 14:49:45 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Chinmay Singhania <chinmay.singhania@gmail.com>
Subject: Re: [PATCH v4] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Wed, 30 Dec 2026 17:49:43 -0500
Message-ID: <20261230224943.24900-1-chinmay.singhania@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215152210.31489-1-chinmay.singhania@gmail.com>
References: <20261215152210.31489-1-chinmay.singhania@gmail.com>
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

Hi Oliver, Greg,

Gentle ping on v4 now that the holidays are wrapping up -- this drops
the EVENT_TTY_WAKEUP check in acm_suspend() as requested on v3.

Thanks,
Chinmay
