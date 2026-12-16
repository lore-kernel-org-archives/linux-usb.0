Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447945;
	b=i8Ms4rcQFLBzBK5e+CCu7otYVX6j8nUoSLjTOL6WjIlkkSr04BtHNBqZGGZpRYBD2uq7
	 jq8kBL2zpoy+n2gViNhXbJmbCMne64xeBur5GqKfRz6AjeYotnYPz2i9NgpnKsAQ8XrZB
	 if1TvNAtKi9rX8nHmv+rdEyD8jXGn7iJVvF1/KOezcYbmIXZdDx2clqWYMtAtAEhbBSN8
	 C7vfSUIQNeIkAGMg3D7k1lGKtUjQ9Nlx4C8+cz4NUNBQGi6d3PBle/ixDYR3W32EJPTwN
	 K1jNpS2MdANKoYLsa9oN/9ujQBu86bHGwqgBk7/RVLvV7N8vsBM255gKaBliV2I/48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447945;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NW0HtL55H0dnDaf07Yhxb3IgZDSWO6rBhvpGUnS7S3U=;
	b=ke2RceG7IhnFuU4GQ5q5SazqMRD6t4+OcwE5SvdThBFZ8ffeRW85AxnrIrGaQkVlqyp5
	 oxfq3ct1hcAxkHe8SNdlaaKALupGDZy/k8eEveppzhjNiFX7OWxnSJlXMZk67nHX9hLHU
	 KYt68pn8cAsCOG5O/kDTYtXYx1ejiX3geqY2k4/cDn/liXdlSYaDjVTsRq7hCGjuq4Ztr
	 eK0gfY/ngj2JQoMBw78NZmpdtCkJbEQ+oc/i69odqGm2UxnhiIKXbks2s1K/LVQDzL6hb
	 mEgD1P2vfBMcULzoYFgOE5XNslHVXK3Wsveg1/jl+eM/jW9jkUeMrcd6EL4s8MjGBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFX9voQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66EC606A326
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 19:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CFX9voQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF99E1F00936;
	Wed, 16 Dec 2026 19:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447944;
	bh=NW0HtL55H0dnDaf07Yhxb3IgZDSWO6rBhvpGUnS7S3U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CFX9voQ4Op5krBdCSRRN/SpgsiRH2eVxgLckCgHlV+vpVfomad7gaNJJY/HE/dSdW
	 Ii6XSYHiVGvEUVDcxO9w9lvLef6JdnxdBRs3MDeDuVRdG1Tegi9CuuBZhgUjJpkvx1
	 UwGrjKvPOV76UT4infZI9EITvbg5SKkcz2opZBVuwNLH+lPVNghcLclzVE06sG4tdA
	 uXVCPC3s6lnnmItdT6R2FtBSO3KXfE5AkiSoPyaXMJr8npdC6aKcGB7GIaRbWJqTa5
	 Iee8LZR+F6/18MbeNqJLyhc+eIYhgSAdRvgLi/3riNIKqpGTRpYz6h0ZMcMqAmldqS
	 JwZzJbI8dxdLA==
Message-ID: <sashiko-outbox-273700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/6] HID: hid-lenovo-go-s: suspend, resume and RGB
 LED fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:05:44 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("HID: hid-lenovo-go-s: Use brightness_set_blocking fo..."): 6
  potential issues (5 Medium, 1 Low)
- Patch 6 ("HID: hid-lenovo-go-s: Retry the device query when se..."): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 5 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185036.4054=
918-1-derekjohn.clark@gmail.com
