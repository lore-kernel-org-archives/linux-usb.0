Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749286;
	b=gbn7IN2AdCwSVW5x6MzD83055/K2mZZi4RlsXOD1V0VYz8jQLvFcsSwGKPXfp6VdgpyV
	 KZi7VhbNP37o0Ep7sY/UiAxP58hEHmGANAGAh6QS/vupQ+EV6h0nA9Hm9qxllXSRJVqgS
	 GQOZd4qbvx3kfHkLFWLm+jkyGu9dWR4P0t296fOY8W3KB+R3WzqXCec7xgtqH7g+Zaw6U
	 V2yhuo1Wfhh3zv24kMf1rkDQZj9L3bu/LQauvrXHCVZtHfCv6X/4QkpICU2CBCV9nTS8f
	 F/3xF0VUmwb1lv3+yqrEleFzj/FccNYYDYYuD0RpvXnSSNosSOm554nix+RyZHdeXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=15b2ziSJvXHXsVMKsHQrAB4mDFHTcjUj5uWjzxR8DsY=;
	b=PEjoM8y6vlfFpQISjJGERk9vJRw4lu3D1Flry4xgHe2j/kZui+MTtq/JkBFQ+sd2z2Wb
	 mWoFoMAb/PQFLkeWiEnKUpFOp0J8fTgRfs3NQpcFtOPDURogtf9VPWDUjvZlAkyKsiXqO
	 bztkYfDirRyl/AEVINxXv4w1eBO38gYRFF7N236IwNqwA9jNs/2VPj9siPp2TLwGEaYjo
	 G4kMpIQ+eNIuxRY7DQJxwRe1nZNxOJ2ce5W725TEI6MamD921S9l8rQ9fdVDCOzxxgJUz
	 OStVYqHgBGEG41yCTZHPkwk2ffOMgXU+S1ejpUhVBv62MhPW+dM7n7OVaW9MZlsF2YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtsBYqwd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DC5606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 17:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtsBYqwd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7AD01F0092B;
	Tue,  8 Dec 2026 17:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749286;
	bh=15b2ziSJvXHXsVMKsHQrAB4mDFHTcjUj5uWjzxR8DsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QtsBYqwd9pwkR1Ox8y6b9RVOeBYjCY8BL382XKEZFwCtazfhdtYMRAMuQn7vZXycg
	 MaJLfhEox+cnmLUS9UstJiCcsVw3m1W4xkYrq7X85ZvmK1iFVi/r4yL2KRe/zBlx5t
	 OP2h11ZBYWeDry1fTtGh2j3D7b6/MaXZjzK7KD3T5DoxrHivEE8iqlJ6t4UHfmtHiL
	 SQas0BeDyFoj7jggP3bgTIaSKx6cbk7L6heXgaMJOEwXdwFvLInDVv8+Rah0STVBMy
	 EKpBDtyvSqC/8wPWshWJEAt7jNnSDp81hLQQa0m2tkLruyUIeQYTnKoHWgYekCm/SN
	 ocRuZfKSzg+9A==
Message-ID: <sashiko-outbox-257129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] USB: serial: ch341: fix character loss at high
 line speeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208160626.17200-1-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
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
Date: Tue, 08 Dec 2026 17:01:25 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2-5: no issues found.
- Patch 1 ("USB: core: add helpers to kill and poison several ur..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208160626.1720=
0-1-ms1qaz@gmail.com
