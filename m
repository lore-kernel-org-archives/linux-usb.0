Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913486;
	b=gfsyiubj7XT6nNNo3SX5ftQOr5ecPc21v3fRiS5lbANoCSSY0sY73UoFMZRjqsRDx/JT
	 itvs4hQxCB7b+I0mZeTtx1EVBJDJXAOYFd9iJTIJ6NlMWdMD2NUi3+DiMDPnqO4H5dTF6
	 LN0Ctux9A7l9maPj5aYIY68JNqPyj81ikqneGnLo9iWgMCQREZ7Z0dMkJq2dFoMGcjESo
	 SjBGlxAQVvIeJib3Oc6fejV63EvAzS8LnuQbJb/tENpmxnYj4gQpKOIHG78fHFw6o5zr2
	 LbF2MYs31gW6Fcht3UfUJoDXVu7UIiGpc5E33KBsz1NF6Xv1zom9+N8ZBGpTBIbE77w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TfoQE+e3p0EfpHxtxG4XYVKkR/ZdGoTOy4bHiQKq/d8=;
	b=NjXB64dBPnR2y8gdfhwZUz+ywZ7qaw4KOmmBr2F4JLl4IrMnjXR8S3F+Irhl4EoQ4b6s
	 CNBoI750S4ZmmeWswI6gVPuYMjHIdlzTT3aTyGauUMMrCgjeKdkmJJDZ3DQonGlswJfUG
	 zIDjAEoTI+LFKazE0UQktmbH7l2nx8Fg2uy3vk33JhAz/y/qcQYcqKoYLTfqlpxvEQmHQ
	 2xiAWuV8ZKxaP9xpXdD3vn26LuHEF+Pu9/G18gkN4Mb4Fi6HYOce+E/adB/oY5msCAbar
	 ECR+oa8sn42oKXGiQJfIrixqORLuex/iLQHkfY8MgAVoCNWTe0YgukDMbW3rmGq0RJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwzYbHgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E311C606A329
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwzYbHgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93A421F00A04;
	Thu, 10 Dec 2026 14:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913485;
	bh=TfoQE+e3p0EfpHxtxG4XYVKkR/ZdGoTOy4bHiQKq/d8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KwzYbHgxJVaS69aTwOBz7rCBJ9egAYy/lSxOZMhT5KKr2Hne7R52U98WAA1CkWFw3
	 cT8CUUqzQYNfYR2hJumfrfAqGQJIXWG90maV5uYfIUSe4YArjU/xO3qO1xjO3oEysU
	 l0zKc2H4jhCmVnhhniD633e9yzdvV6g/XhNZ7VhKzmvKmCz+tXIewlYsIUKumfvehp
	 6Q6wuBHHCczeq6OJsEAZxnCDsKWNm4ulZO+I7LXYxGsUDl4gqJEVn6Pw4/q7BmSNqk
	 28+UQIxZdBjUJ6uE+fJs82rZNTqQ1Sb4yASB8sONIAWTqWWbr6xH6eJRHwI3EXwKCe
	 Bw+IW7VS3HaPw==
Message-ID: <sashiko-outbox-261319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/10] Add initial support for Qualcomm Halliday and
 Samsung Galaxy XR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stanislav Aleksandrov" <lightofmysoul@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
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
Date: Thu, 10 Dec 2026 14:38:05 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-8: no issues found.
- Patch 9 ("arm64: dts: qcom: Add initial Halliday dtsi"): 1 potential
  issue (1 Low)
- Patch 10 ("arm64: dts: qcom: Add Samsung Galaxy XR"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 9 and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-halliday-d=
ts-v5-0-43cdd5b695dd@gmail.com
