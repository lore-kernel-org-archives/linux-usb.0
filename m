Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797167772;
	b=joAKZaXTvfSbDmkYPWBJgwBlGTF8TVD+MVSRxgtQDwTlGNf3H2AeGX2cIdeGpNA28Ijl
	 qs1v5GPZ9CcTYltUEcK+qSI6UG/oJ/0M1ltEHvAxsUY48nqM+IniliLmF2dbp6u1frdrO
	 5PKoZcX+FWx+1zGyJr/oGbu/vNZFPNcFkCcxma1Ygt94XNoOV0GkJqo0INMtwtBqBVsqc
	 OTYuastj4fu0JGVzcjlGqRFqeyu4JR3TRPNf9Z3KkLBFMiBP6sdpDzpRMOnHZdUVrppNa
	 x00TCxMUBonowcCLcnhu0Zt62FLyW+gt+qhLETRtXukGpyyvW9N6QSURhzre7GwZEPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dPpIHKBpDs0dAYBy7GwJ5LRzTW28kMPUmlzqjoP7XQQ=;
	b=GTHj15hU83pZADr/gAzSSC9FWDyo4sMZ7vUu3tikcNXxM63kd75VQLu97CJS5iguw9ZI
	 pOY3GN0Ayo6zX4gN5k+A1w++Pj/sD05f0wxfWQ54saKRTVQ8pGdVAg9qZuYw4TNxQ3eeL
	 a3cwvXPFmUzTeLXUvh+9L03CoCYaa2K8SKDGYcxGpmRwZebyn4Bgi/lZgSU6W2blsTJM4
	 M6cpikCZX73na6098aBOONroQ5JqDVjUQ9m+MD4ldbyQTkJlDAJa6EllCa1QeWdsvuYbv
	 NGd5Q/gMiKq2qiOG30iXJFG7pzyLoJ/2HxOQxS58m8PQuRbETO+eIyp81g36hUY2Kuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfhqHWid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3467A606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 13:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfhqHWid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF5561F01562;
	Sun, 13 Dec 2026 13:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797167772;
	bh=dPpIHKBpDs0dAYBy7GwJ5LRzTW28kMPUmlzqjoP7XQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JfhqHWidpI7DHNos2nrrBv/ViRixLHyGCIjc3CS5EYxnL6eUxZplFS3LTK3BX2JWD
	 3U2owl02tRbIdfNMmx4rxIBknC5kAC4ub4UiMIOkGaFPot9NNcc+Hd1Nu/dG08vO8y
	 JrqNO+duNkaVwWZGCkZlCesufJCZauOeL4+iqyJDBdsvVoOU0v45gj8pydGxFePcUf
	 04rW+sz/Y/3Z6xBDx5aUbpZUQSYPRiBIG8CYtkyC+mW58AMO0a6gvWpDzcVy8FXCpO
	 Gu4OLjrsf9Pgr8RoCa0PvO6+OWkyHviv8tqQJo0fz2RAdNQ8L7+MsAsrwRU8nVr82l
	 OlF9TRyBUIuuQ==
Message-ID: <sashiko-outbox-266798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] thunderbolt: Add KUnit test for failing path
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Basavaraj Natikar" <Basavaraj.Natikar@amd.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211183555.3905904-3-Basavaraj.Natikar@amd.com>
References: <20261211183555.3905904-1-Basavaraj.Natikar@amd.com>
 <20261211183555.3905904-3-Basavaraj.Natikar@amd.com>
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
Date: Sun, 13 Dec 2026 13:16:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] thunderbolt: unchecked NULL return from alloc_host() and
  alloc_dev_default()
--

commit 3cf34714bf9c974f2c6f4849b97d8e3c883eefb9
Author: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

thunderbolt: Add KUnit test for failing path allocation

This commit adds a KUnit test case, tb_test_path_alloc_fail_hopid(), to
verify that tb_path_alloc() releases all allocated HopIDs when allocation
fails due to a conflicting destination HopID.

> diff --git a/drivers/thunderbolt/test.c b/drivers/thunderbolt/test.c
> index b36bbe8bd7c18..f6831f8b4019e 100644
> --- a/drivers/thunderbolt/test.c
> +++ b/drivers/thunderbolt/test.c
> @@ -909,6 +909,42 @@ static void tb_test_path_not_connected(struct kunit =
*test)
>  	KUNIT_ASSERT_NULL(test, path);
>  }
> =20
> +static void tb_test_path_alloc_fail_hopid(struct kunit *test)
> +{
> +	struct tb_port *in1, *in2, *out, *down, *up;
> +	struct tb_path *path1, *path2;
> +	struct tb_switch *host, *dev;
> +
> +	/*
> +	 * Two DP IN adapters of the host and one DP OUT adapter of the
> +	 * device. The second path wants the HopID of the DP OUT adapter
> +	 * that the first path already holds so allocating it must fail
> +	 * without leaving any HopIDs allocated behind.
> +	 */
> +	host =3D alloc_host(test);
> +	dev =3D alloc_dev_default(test, host, 0x3, true);
> +
> +	in1 =3D &host->ports[5];
> +	in2 =3D &host->ports[6];
> +	down =3D &host->ports[3];
> +	up =3D &dev->ports[1];
> +	out =3D &dev->ports[13];

[Severity: Low]
Can host->ports or dev->ports cause a NULL pointer dereference if
allocation fails?

alloc_host() and alloc_dev_default() propagate NULL when kunit_kzalloc()
or kunit_add_action_or_reset() fails rather than aborting the test.
Adding KUNIT_ASSERT_NOT_NULL() checks on host and dev would fail the test
cleanly instead of crashing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211183555.3905=
904-1-Basavaraj.Natikar@amd.com?part=3D2
