Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570498;
	b=Oa3z3eLb7JAMz/4PVRRMDGm91KLcb7VjEhwKURcOZJImLsXiRC9h1sVUa/2LWMcqQP4h
	 czt+tHp0z0DTzJu9SIC91AURXwYQCEMKgBDyBLUOkF9K57zNBzgTZJdABvyHiFyTwebgk
	 Z8jp3LH5F9EiA2geNXWqqEY91aqrXCCqJ/4ZCzJrZS5dNvoMtpwNGkYegrf/Z1tpRjy2g
	 kY1N/rB4YKYS5EHnrdQQtGdjAohwytjSYDxBrdsgWFdqNhWaK/whu0aFr4QfZZUL7i5BB
	 tdiIc45hYNUk/YuIi7+uAQjExLALxfUA7mJXhQUyGOYYHi+PgMQ48SRquCDapeHW8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DbGD66drr1Y0AsGSoCoLFll4nHepllpvaH2LARU9hto=;
	b=g34/Jvgmlm0LP086b1oFZ/IDLpy0a1bRDannQHWUsHTHGoFocgeo0XNC7ilGOaPkTFB1
	 /xcj1TYIQUzBkTLWl+bmzFcbxM+RV4LMDDpmTmb/XAkWzUDH55OuOuyTzYQ8CklsrZk0U
	 oM0an2rUMsYANGZiAdHmV+UT90RHm72ClgHY3tw5VQWJA8q5MR0UV8/ZWDpE/JPwLrHb+
	 KPxrKEFaQPSpPOP4apBSuzheWa9hRZ0pGA4FP91cgvuc9DWX1Kc0VAbJJbRJ9x+6N87NE
	 QpYjaCcRe+l0PTylXcPcZCcvPY65F8F5v0j+/406p/OQAVXDlR3dXaPRNcgwmpGwZHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RSO3L+/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AF9606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 18:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSO3L+/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D056A1F000D9;
	Tue, 29 Dec 2026 18:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798570497;
	bh=DbGD66drr1Y0AsGSoCoLFll4nHepllpvaH2LARU9hto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RSO3L+/Y6KVRkp1OM2Gbu6Wn23q3P+XI4eIw1uq6wRiACvkWvUAG0DWHgYF8pTNca
	 L6GsgTvwrVNiaobPLQa7bCCAxER8eez5o5oxedEQ0Xjm//SiqMhx+mHqHwJVIKdLc6
	 I5POknlkkebY2IRjdBWEKSUFpj6flf1NV0oL9MU47doOtmbhRUyh5NAcsXIexA235V
	 MY2D03vjzC4TesdG9zORen4fAblB6d6KuD5sfye1TmRY9O3O0RpBZXJ9GWOBJSXQku
	 Ca5Dd46WD1ws/EcfzPBqgTKN5Aa8qMy26Nj/fTEF2WEpqEJH/dokHTdPRIk2hxm5vW
	 H/usfTUcO0/mg==
Message-ID: <sashiko-outbox-291955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: misc: onboard_usb_dev: describe the USB4604
 core regulator supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
References: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 18:54:57 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-usb4604-co=
re-supply-v1-0-ac5baae11e54@oss.qualcomm.com
