Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297308;
	b=vspQeLVGWj4b2/xh/TcgTnlOFtCxYTKgPP/riM1jsiCj44i211IpsAt9X4Ci3fB8QrpZ
	 pHs/888FrI7IBQYTSEyCF1niUNxr1DA2DJ97/Wu4d7R5ahBm6SpuBbZOemMihpIKcKFkb
	 7UGJY2B8Sy0A7XnLUbg1BK9zQ93nQIelg/35TAvzfeL3k9shjW60yKOSGdjWGpuMffEf0
	 z5aSEVrkF4/bk+BEJgQ/zqjfIOxwuIeGfsqpqSmUuUsziH+v7PZclO2lSQ9p3J5YWcfmw
	 vGdbZquBS+Z6qntS7dkPPeSL+guPyVjKrJBgpyCuyxhZxughKcugYPM+6WYz3ukzuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nQO7VWmBf203UYlqMw+vz/3AbBpqmxMsurP+UwfCZDg=;
	b=4a6LqFvmXJ1t22jYTaabiTcIyuqIWj4v+ejuPlZPQ2FR9QZNkEsA4CqFLJv18ACkPwCN
	 1yIgfOfb9L5eD9s1Htfm48cOMv7UyKAMgut0nvAenEQWf57aR6dgfjYp8tChlrfqYPPpL
	 vMqljLmvg02L3D2cyv66q502N83nVOP7d44aIo1xLg2L3wEfEgOPHXGX6Jmp/XsKWUvDW
	 w3jvmi1SL+EEWU0dy4JYK5/1eWNrG0AL6VGjcgPx/fD+K7kBw42MBQb4NQeqR+1V29yiK
	 /R3MrcwDKlfJea6sxLvHOB5Ms/EmDYv5jCpSxEL/L3Kkw20ixlF4u3bZC4tYNhquR/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsFIZOzl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47FB606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 01:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsFIZOzl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DCDA1F01564;
	Tue, 15 Dec 2026 01:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297308;
	bh=nQO7VWmBf203UYlqMw+vz/3AbBpqmxMsurP+UwfCZDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OsFIZOzl5Vag1tumLQ08OjNxS4w6Oa+AUPo0Ld+fOcH5W5bFBcSeF9mxY290opQUs
	 aMbSp8+H6V4N40F19nvMZrCkj8z6a8gpMmoIeiECQp6VGOMI73oFXfQSfYgRT5IHZP
	 MU7xgEtdU9td+SmRV8ueqXKFjTRrm26WgL587RMRByoF96klCAOh1agwg0fzAV/sBH
	 YVHs4JlCjFO3IRkVdJvskn/kBIbMLn7ZR7e0lBg7w6Ng6mdx8++xzWFJuWiJJoJbtn
	 pDFEqeEuAMxFxTCIJ+uOUmfRiJGrcLYGUpS6GoJxMwriAoBoEexgtaEKhc4c1xtRhV
	 osWCDbeOrYeMQ==
Message-ID: <sashiko-outbox-269746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: typec: ucsi: Fix deadlock between port
 unregistration and DP altmode work
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hpYS1MaW4gS2FvIChBY2VMYW4p?= <acelan@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215010559.1800104-1-acelan@gmail.com>
References: <20261215010559.1800104-1-acelan@gmail.com>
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
Date: Tue, 15 Dec 2026 01:15:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: typec: ucsi: data race on con->status in
  ucsi_con_mutex_lock()
--

commit 39604e345f3c37f62922f5cf63cdd08790a6b03a
Author: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>

usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode w=
ork

This commit clears the cached UCSI_CONSTAT_CONNECTED bit in
ucsi_unregister_port() before unregistering the partner, allowing a
concurrent DP altmode worker polling in ucsi_con_mutex_lock() to observe
the disconnected state and exit.

> diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
> index 9d28d9d9d5c6c..fa4a7889a110e 100644
> --- a/drivers/usb/typec/ucsi/ucsi.c
> +++ b/drivers/usb/typec/ucsi/ucsi.c
> @@ -2024,6 +2024,7 @@ static void ucsi_unregister_port(struct ucsi_connec=
tor *con)
> =20
>  	if (con->wq) {
>  		mutex_lock(&con->lock);
> +		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);

[Severity: Low]
Can this clear_bit() trigger a KCSAN data race on con->status with
ucsi_con_mutex_lock()?

When mutex_trylock(&con->lock) fails, ucsi_con_mutex_lock() reads
UCSI_CONSTAT(con, CONNECTED) without holding con->lock.  UCSI_CONSTAT()
expands to bitmap_read(), which performs a plain unmarked load of
con->status[0] concurrently with this atomic clear_bit().

Using test_bit(UCSI_CONSTAT_CONNECTED.offset, con->status) in
ucsi_con_mutex_lock() would pair with clear_bit() and avoid the KCSAN
report.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215010559.1800=
104-1-acelan@gmail.com?part=3D1
