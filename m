Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629105;
	b=5GUd8tGuoiF2EjmdbN5SxZwb+kgFVYP3DrsRNsO5Qws9unSh9E7LUsoXZR4ZqIqvjQWI
	 xQunJe60fosfeL2zdKsfDUGGSWQi4M5iVH4KDy4+ROTGhW5w9YCmRg8gytNobd+hMoAw9
	 cA7kjMzQ0hYsjRb9yUV0o05/XahDz4oI4NK90gPing/zmDfDOlzCNE1sEECWEK8KxX4la
	 Jh5mypdai1Chf/NFJo72QE8zKDuXTvtn0soKIkxXydpAl+0pfoPDn4G1VRiZVGzpVzPH/
	 +ONVQ1gK54L8UyUnFV/que1+6tY0lPx2B4X7kiXwircTOqI71GGTgwq65nqfp2QPyTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629105;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qb6azpwuoluMusFVjOwXgBcpsn9aAKO/05/JXJaooYU=;
	b=q3tUu3isGITLIA3HKw/IHc+2qQg8LhSgHS2qoLYmZeHb2oIoObAKGtYy5wxGdD3+fmhv
	 l7g48CdeIrkGdKr36pZZ0SD9ehLTKLtvXORiWjn7UP8swhmmbGrxd6f8GbUq8OaYGJDt+
	 1wQ1FhZn23BTpbKXAN5u/Jcsh4zYHwrJxjR1peGnxqCTp9cPtFthFhRfdfAyME9q+IYqf
	 m8Kwo17BMKM+nejd46OMLP9aQRUdzBk9580KQLYuanVObCZTuCCCu7AcHpIBfc8kuAcDI
	 1jExdVcIUgs4UdQ5ORCsMl3OmfCirGZJawYBDN8boPcZmmiJ8AW6JpPvGxMu52BFb5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6h3AYdf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0E1606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 11:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6h3AYdf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A391F000DB;
	Wed, 30 Dec 2026 11:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629105;
	bh=Qb6azpwuoluMusFVjOwXgBcpsn9aAKO/05/JXJaooYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K6h3AYdfg0D0hiWXjp/eElribWdO394kjeISWj2HrEDAb43iG0FsLVHQAmmBkLOk7
	 +De46kdwOpa9DBAvVk0rf2/fHY7l3373KIubeFlVLS0AYOcE8HqQ/60TKm5u/gCwb4
	 j4GUI0B8/48Lmao8IsDO+S5dG7dUnAeRry615ZEk7bDoabDksNxy/6e2+k1a55LKJs
	 CKOXddEOngFcQIeSyJICaxgb66P2HwjJ4Z6kTEcVEHbEIWWR+vOZ/OWNypy8jzSCSU
	 SCSHyjY9yYEzfafT41Ht+SIGuZpYLNJDrujo2wDOxOeEm1d3HvvI4wE6zKj1oCwN+j
	 T3NQYvTTMRI+w==
Message-ID: <sashiko-outbox-292747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/6] usb: typec: qcom-pmic-typec: fix charger detach
 and Hard Reset recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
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
Date: Wed, 30 Dec 2026 11:11:44 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3-5: no issues found.
- Patch 1 ("usb: typec: qcom-pmic-typec: wait for CC debounce in..."): 1
  potential issue (1 Medium)
- Patch 2 ("usb: typec: qcom-pmic-typec: drop the software CC de..."): 1
  potential issue (1 Medium)
- Patch 6 ("usb: typec: qcom-pmic-typec: pdphy: turn the PHY off..."): 3
  potential issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230120000.6200=
1-1-vladislav.poplavskiy2004@gmail.com
