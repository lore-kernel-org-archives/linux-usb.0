Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985661;
	b=sDIsG4ZDyjxlMAQpCJjactHqZWsqd2IKlATmqnYB01MAWVPQwJvo31U+6EFrgYivTqKx
	 iaR5RO8i+J8PzCP62zJDik+NCE5UOqYCoa9i5TbBI+zZcB17wQWOKLAU+CahMN2bW7f3F
	 YUPQ34S5+qssLs43RHoHzAAmswkwsVPEhd4Xm7Uq8qKa7+iLagA38MbrLXnaANPhf235S
	 7V1e7cmYZL7H1u12UKBSaRNoJTkeZWjblK+ieIQAlHou8hINfpgbKJBFhgGKf1ue4+SIL
	 ftpXcHO23BiM1SImhliNIUsp/QNaLGEV7pdScGAJz3wHmz9YgBle077tcsecIBDPR+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U1Ijj5oqQVdj2nq3xypRjZBHUoXkvPOgXBZ3Jndyqu4=;
	b=TzHZOzcCc7Rs4t64sJPEtHlu+ZW0Dl3eQObM1g8RyFQLsdLkq4HPVrrg7kd13FeXIGUn
	 +yhBCQAd0AvLIIbV21Uz4/BBlmO4pfkBCKht6hnUJsjlWjdYBXeyJAOFXAuY6bhse641K
	 F30qdyiXyu0CLFiQc7IKgdX+LGO8BQIhVBWdefZ95fjjKCmrPtLIEWdem/IEtw1JFwH9e
	 U3VtLCpPe8STtPEAjnWsnmEohClF7HLT4XGA1JPEEP4us7+ByEBDa3KoXZlkrJI2zfwHZ
	 KC2Dl2Ve1OfRnrNOJocbr6ZTpkitTZjeSe6QhKr7P640eMVELfaxkk5F5Cvd2sBM2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogFybZtU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D518606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 00:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogFybZtU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18901F000D9;
	Wed, 23 Dec 2026 00:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985660;
	bh=U1Ijj5oqQVdj2nq3xypRjZBHUoXkvPOgXBZ3Jndyqu4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ogFybZtUiUg9vN1r2B++nXJu8Ri1mFdVrd9txHdQTWzdgcsXHMM/xikXg+TvF+o5e
	 FM/o+zrMVB/2qYkuXx6iDZIxUb6uasdDn5DYbZEChqr1Ei0IEzwQtli52eTbS0jA9N
	 Ur4CC32KJ/nzipnuDparjpA7b8WtHVeFxJVWp21XIFNS54bYjZFxlsCHI31mjfRbnj
	 ZLEb5NDCfTcWfoqT7JYOm8HGZEqm2SnhMIxwUFvDx72DvpokoDnMuGfqorRIV5wsqb
	 3naMVei0em9DPkm7lBFIuUf1X622842jYgkVBi9JsGjDGBtG70hC5x+tDnZI3NgTp/
	 ZWRrPg6/N/SnA==
Message-ID: <sashiko-outbox-285177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_sourcesink: fix descriptor leak on
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261223001726.3714481-1-zhenwenliang@google.com>
References: <20261223001726.3714481-1-zhenwenliang@google.com>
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
Date: Wed, 23 Dec 2026 00:27:40 +0000

> sourcesink_bind() allocates descriptor copies through
> usb_assign_descriptors(), but f_sourcesink has no unbind callback, so
> they are only freed in sourcesink_free_func(). Every bind/unbind cycle
> of the gadget, for example by writing the UDC attribute of a configfs
> gadget, leaks the previous set (a few small allocations per cycle).
>=20
> Free the descriptors in a new sourcesink_unbind() callback, as commit
> 3b6b2bb5170c ("usb: gadget: f_loopback: fix descriptor leak on unbind")
> did for f_loopback, and drop the now redundant call in
> sourcesink_free_func().
>=20
> Reproduced on next-20261210 with kmemleak and dummy_hcd: 25 bind/unbind
> cycles of a configfs SourceSink gadget gave 53 leak reports through
> sourcesink_bind(); with this patch there are none, and loading and
> unloading g_zero, which also uses source/sink, stays clean.
>=20
> This problem was found with AI-assisted search for siblings of recent fix=
es; I have reviewed the analysis and the patch.
>=20
> Fixes: cf9a08ae5aec ("usb: gadget: convert source sink and loopback to ne=
w function interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223001726.3714=
481-1-zhenwenliang@google.com?part=3D1
