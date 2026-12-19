Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668655;
	b=xoHw27WNGysztZHia7mYMkhHoGjaE3JmLEvs2icZiLDIctgzAIccPvk6ldYM4Z6TJNhY
	 tnX89XIv4MG7PZY86jtTazk+GHW5dH/u1vVgBNHwbsnxWY4g7+nYf/DukQH97PwnxBEnU
	 wgCL1lYEqNTiZdkGhGdDW+GTMO24c30Q8AW8tWd6+4mnSHvMiFyZanh4I0zyl7LaS8KEt
	 HHyfhXzF2u0N7c+TvbuD9ojvtDrvO3ipNcmVXUZIW1Lkjf710R5m94kQMPWKn07LjGFQJ
	 a4IyEXJdVcN1thOOhx/zfw/mSdh5cXXUd5FRjCBY3cYtRnc5WKYzF00bR9DDyEeNvaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9pbDnB8fhEtWsgIC9L6OhJCVTmpdWCCrzM43wN3APOw=;
	b=oqef7y/k+N7tCNA8i5QWykHh8uliMQytTBpOWI2q1tcBOk7KOHb1j7YaR1ltc676PBPv
	 f+Th3iDycAoy2g4Lv1SFfugUC0i5G9lOiygPRAjCP7/JwTd5dUwG6dLn73lFxkbaarL3I
	 VqsWb8DbNxM8xjf2lxCTvpAyyaMPmn8WSLwgrU8tIwWtKDFN0LIziTyA7IRSGlbdZgluf
	 S7fvyrbB1cmrLzmL9/b1m7DKKP6My4MbZf7DK7Ecgmn21ci5+nbB3GXI7XRmm7Ke6HP9j
	 WYU1Nr8kaAt/Y3Uk0y5v6/FiLbePWiKo/XdyanSciFeZrRJVOLV4bj9FFvSgSbHgP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e3/k1LGR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD30606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 08:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3/k1LGR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2611F000D9;
	Sat, 19 Dec 2026 08:24:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668654;
	bh=9pbDnB8fhEtWsgIC9L6OhJCVTmpdWCCrzM43wN3APOw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e3/k1LGRoJR04ZI0U23237IQK/DRgwa5jdQQvWZ+I4HdFjB1LHs++lVirfob7jJxf
	 RbqAhbuux9dTNDnzDk6OffLZfsQgGF3bXPkOZc0qj2A4bxFda+fobJy3/D4uNb7Ri7
	 qltxTfrtjMBbETCoaiwqOiKdcQh0FOjAM8UuB4fEce6DTNWpmUPhw7JZE4xVlmLtXt
	 z+NcYdDpkwq/fJjijVCyfNOjGnUeDC1op3/aog67Y9f3gGGB/vp5SzO2qNf+KanjCH
	 9xWVyNIFE7ExDuxYs9Tzyb+7s58T6C788f1kpQv+GgY1X+xg/LbYl3seY9t4ZwfEgw
	 gSxVQ95wSo7UA==
Message-ID: <sashiko-outbox-279228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] usb: gadget: f_fs: defer mm teardown during AIO
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Thomas Pampackal" <jeff.pampackal@oss.qualcomm.com>, gregkh@linuxfoundation.org, david@kernel.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-mm@kvack.org, liam@infradead.org, vbabka@kernel.org, peterz@infradead.org, prostitisgabriel@gmail.com
In-Reply-To: <20261218082340.3402819-3-jeff.pampackal@oss.qualcomm.com>
References: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
 <20261218082340.3402819-3-jeff.pampackal@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 08:24:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: f_fs: stable backport missing NOMMU mmput_async()
  prerequisite
--

commit a8478b6854dc75b1ccaf00cf91b6838773eca573
Author: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>

> usb: gadget: f_fs: defer mm teardown during AIO completion
>
> FunctionFS AIO completion may release the last active mm
> reference from ffs_user_copy_worker().
>
> Synchronous mmput() can enter exit_aio() and wait for
> outstanding AIO completion work, potentially blocking
> the ordered FunctionFS workqueue during gadget teardown.
>
> Use mmput_async() to defer final mm teardown outside the
> FunctionFS completion worker.
>
> This patch depends on the preceding mmput_async() NOMMU
> compatibility change.
>
> Fixes: 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>

[Severity: Low]
Will stable backports of this patch break CONFIG_MMU=3Dn builds?

This commit carries Cc: stable@vger.kernel.org, while the preceding
commit "mm: make mmput_async() available without MMU" does not.  Since
CONFIG_USB_F_FS does not depend on CONFIG_MMU, backporting this patch
alone will break CONFIG_MMU=3Dn builds because mmput_async() is absent.

Marking commit "mm: make mmput_async() available without MMU" with
Cc: stable@vger.kernel.org (or annotating it on the Cc: stable trailer
here) would ensure both patches are picked up together.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082340.3402=
819-1-jeff.pampackal@oss.qualcomm.com?part=3D2
