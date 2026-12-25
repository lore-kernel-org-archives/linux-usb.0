Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189308;
	b=5tR/fZ05kocwS/X9BLSlW98vFFebscR8cdKjgvTGa+EahE0zdh2hqNFvtWhwk+tLUAsa
	 kMtz37DcPxgoxAbzYDlhpwtIC/0Jm+18OSTuXMTfEJCE2MleNSeRzu7CRmTGuEG5kWOOk
	 OHlynkusg1lFwLU0GB1AVYhgr+h5V/Kv09qnguZ/JIfU19AqlewxvzsQwaCfs6xqepL6D
	 oJZhpuNPD1zVxQTbZ1Q/lMC7mFYSquIQtgRuVIzsOQhQPmEU1L1419K/wQFqOcecEmnYa
	 GuVuxptUxRxXqNuLTwVWgYYOrwYJU7K/iXWwnUJGpvqPh1/GIBJeWj7yo09FoAEoouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oX3Gk9xOL9MEYSvABUl2+bJ10GF5uxiKgn1eIFmX5EY=;
	b=2LfqhLchk6QoGNdeVVTewDZ1+Ym/w/RilAQenhbd/M7r+0JjwoPHEfOhI4AsEzC/YbBN
	 q5DB/RNnM/IMpUVyZOlmXd2hMzrZJcSMpuBE1+x4r9aBNgRiFEkN68xYaV8JlMkNvjCdq
	 82g9jFTh3DCVdjY/8HCERsEf+KF9NEH9n/QUwD2YfWVgrErFCF04PECXhr5SYnYbtb+Tk
	 SR6xIYctpIgGXGTTzNyO9P3X1burCE4O/GObZjAg3hbPuW/RjiHh0zu8hvRdUm04Ho8zq
	 rSnIXRc50r7U5loWlISQhV+ibs8SokgmwWUr7+/iycJwMLzgfzPpEzfx2YExOu//Bng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duARoPbm;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BDE3606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 09:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BDE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duARoPbm
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adbe81e8dso4325851eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 01:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189308; x=1798794108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oX3Gk9xOL9MEYSvABUl2+bJ10GF5uxiKgn1eIFmX5EY=;
        b=duARoPbmc98TNdamsFBCJc0ti3mh+oY7h22pEaJsNqq8VwIvXVUyGcGkFuFzos+Wu7
         37256aodm/0qTA1VbZjWbG5D2LzZ3FP5CdE/Oerhx0sNKgk4Lds+H6jIXu5THNz+7cOR
         0I+EJxWKmTqfR+i4OAYxEtqgOqGcRSHqWavz2FK3U++++Z7POfzCkv8AmDqkyFFyBn3/
         qJRGnxEmP8i0IPk4WdSpsPyuHuciSlcw+w5VafWaXGIWvDhXd1NQkGHn7Qq0rpi07xdG
         8xMEqXgX4aPVZCtwnJ/1JPW0lJX4fnq+j1boX/l/Zx7a+V/ToErKPWFqkpzB0+z3zH1X
         yIUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189308; x=1798794108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oX3Gk9xOL9MEYSvABUl2+bJ10GF5uxiKgn1eIFmX5EY=;
        b=wpnncaXe5M+Jnxgt9vvsWry6/RMc4MpOZztU1shRO0zV8zDJzjmZpGwYIG3yf+dSda
         KAcC4mSv2fWCZNFX4tW0ld9FH633bf6TcLfz09X8PsDgxoY2hJs6idP26cEjaUgkTjSK
         3FVcfwH/ey8nRLgr7NcMsFc4R5s29DnMbhMYwt7sZyneblzaoc+uqK0y41ZQxrXWeP5Z
         8ksV1PcKSmJVmkVc7tUNVEm+XsaIoQ9MAWmEQJxOWTDX4XY0LHQMy1Gzak8c3g0Y38As
         tYyNs04zP9z11PQTYEa+6eHSNi48lO8h5AUk3t1zoCLunWhfRT2GS7+FdSd+xB+/n5er
         AgDw==
X-Forwarded-Encrypted: i=1; AL+hErHvyr4pMjw3mvf2JyzDWeKsaJqYZAWbEZFemHHV8L0/LQ7PzFbXCKCQh6M24MhjPoExJuzxcFQ3/pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4mAKT06FA0/odieHKiAKNRDqlWnRayZwGMNb2VqBbxlrOmSRr
	kLg2TbgGN6fr/YkeCZm2RC3N3vM6UR+1vZgF5dRZ/pVUgrNzH6Qcwvv9
X-Gm-Gg: AZFdTZdXtWho5gTEhE1A5K36i2Yq9jr3jAHOpnKnVlT7Cm02nrpg6Wrouo0/ZM1ACMY
	fZ7QM/v6er/7RZZ484GRAsfGyL1JQbcBcHDgAfIrgkCirTvRzvCnE7FpB58jNIQhfAYrbYNb8s9
	/F5+kFa023VeJhIxL0sM2OmpigtCIKl7dPPQ7uVjRupu6CuMYIKchA1epNxP+1opIGAUQgyCpz1
	aoki3OQRgtvs/CiJ3xDe3+3aboCtiw5+Bgm8fwfdfN3cqnMkT6PgQzWOP5zIcoaiT4pmDsbQMG4
	7Go7EFBkEGqtH7Zv+6WiljEUxb/EoO36E7eBbnTMYiXgmi69rxHYXS6mlJKVBZ3mY/Dq1Oviwly
	FBDwZSFxHvltrT2xt8d1ZGkS7ddFpwPqJHO81zwGIf1oWEpI5GixU4DK8Q8YZyDhgbHUzPMFABj
	l857BgdM7ieNPzyAaLCUN86Ttx7cervfX6XBxRUL2I9xQwgSVUKQdyg6P5nYZdCareWklXP6euu
	TDV3ssb6ocWcfeSN+DnHCg1AaSKbgO6mCNnFuiSQk+Unh5kmvX4tG50D98xOQeFKDXAktkIaFZB
	Qp3Sgv0aZ3Kp9YRPnNg+DU5ZIvsFTTx+qLA59FlKObUpy0HSJ3VX2Y/S53ACzT4p
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr16509356eec.20.1798189307453;
        Fri, 25 Dec 2026 01:01:47 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm6403381eec.9.2026.12.25.01.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:01:46 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: sst@poczta.fm
Cc: gregkh@linuxfoundation.org,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v3] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Fri, 25 Dec 2026 09:01:33 +0000
Message-ID: <20261225090133.77773-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aypSPporLQRNYe0D@nr200>
References: <20261220083029.57763-1-vineet789thakran@gmail.com> <aypSPporLQRNYe0D@nr200>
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

On Tue, Dec 22, 2026, Slawomir Stepien wrote:
> used sp->no_drivers (introduced by Rafael's 57c59c0bda8b) here, so the whole ACPI bus is skipped. I
> guess it is worth considering? Not sure how big "gain" would be anyway...

Thanks for looking. I tried it in QEMU (arm64, UEFI, acpi=force) with
test-only counters in device_initial_probe(), using my two-patch rework
of v3 (same logic, u32 flags). I compared three cases: without
the fix, with it, and with it plus a no_drivers check.

In all three, the 47 ACPI devices had no dev->driver before or after the
call, none had a driver link in sysfs, the bus had no drivers and no
drivers_autoprobe file, and there were no warnings.

The only difference is that the fix now calls __device_attach() for the
ACPI devices, which takes and drops the device lock. That was 24 to 28 us
in total for the 47 devices over five boots (emulated CPU, so not a figure
for real hardware). A no_drivers check avoids it.

I think that is too small to justify a second condition, so I would rather
leave it out, but I can add it if the maintainers prefer.

Thanks,
Vineet
