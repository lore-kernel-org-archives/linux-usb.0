Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796124;
	b=iCdJDQ+tbfS9eQfc3wdyvyiR3nYUnPEvtcJp9ueqlR4zlj9Nti+UnZz52QJc+Nw0jnvB
	 MIz2XB5QSlaQlFH4Eu7xlClNibxl7AVDZ4ModmBu1iqScWgOgftjKrjuV27z8/ysfAXxl
	 pFaNC7sa+5c5y/HGD+aruoeBUNjICaTOA4gOJAf6FIuKiFNyUORFY+jkBt7Z4AumS/kvC
	 tGKAAk3p0tTk6ERiUtqceO3vRDFhYh2vkPAzQSxIbF0losaO4p/Bn6/Chjc0LHP0q4Ii/
	 NdLd4kdYLpnMnZfdFGY0tmuf85yMJNcnPmf7DoXTDHlR1uF4v5pEwRj13vt4y4modWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ktRbd1WtN33Zstv4gnyct1sUhTUNXMp/ozo9eULwM+M=;
	b=tpJHQ80ip0SXSK39Di9BO5RYhRDnRJpo1Deg8rZwAPuUKYd6OBxNPX/wLaHkdXpG5vuA
	 fPD2qcXdL0LukTxz7tbKHxjAPEVl3FgWa/gLT8i7spFnZouaGJm2K5HG8vY0uhBu0/cFn
	 9Ssa4YjszxvQW18fDhL7hIVb4TFWlhDHvJrRBzRKGeFWfREUbQaFRvkPOIR8gqRmUfP5L
	 Mt5sCwFHKM2kJycJf0GtjPKFLF2ibrZbi7lHFGX/RoCQEbwYytCzo7ZUr9Zku+lgV6vKs
	 Q/TeDSFBHcXDZ3Lo/DsX04IGVpU1CfVCX6N3RR3hs1aCTvRwJbH6zwSIrr9SfXnMcFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ge5kdHYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E70606A687
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 09:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ge5kdHYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6072D1F000CA;
	Fri,  1 Jan 2027 09:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798796124;
	bh=ktRbd1WtN33Zstv4gnyct1sUhTUNXMp/ozo9eULwM+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ge5kdHYF6umm1Vq9+bYH/BiQZmkTiO3ACrRveS7LcTXwfSGDqyQ0Xi+DCykRFGxNe
	 W2wlruw74o+RbKVmHoC9CoqX72tbXCsOktDFji5WGWtINaqJ0qVqlz0k06vYRdjSU4
	 O6aEeXF8EB+oxs2DglvEib1WxwlKj4HRDHJF3BEFoYQaYJcDw6ma0p/zLPFBgykUsW
	 dMf0LEJo4ZXe/NwPclMMdXrzyjPwUestCSoJORfAlX7magXqT3gkWDrF0bAnK67qRv
	 qRroBGO3ZEcnG5W3k6KMj3n/EfHOyf4PGgrzCeqHaKmMyQvCUyeq7d7ACgiLCOIG0I
	 DYuqg3elwumQA==
Message-ID: <sashiko-outbox-294637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/8] HID: hid-lenovo-go-s: Setup, RGB and suspend
 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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
Date: Fri, 01 Jan 2027 09:35:24 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("HID: hid-lenovo-go-s: Keep cfg_setup re-queueable ac..."): 1
  potential issue (1 Low)
- Patch 5 ("HID: hid-lenovo-go-s: Use brightness_set_blocking fo..."): 5
  potential issues (4 Medium, 1 Low)
- Patch 6 ("HID: hid-lenovo-go-s: Let config traffic wake the in..."): 6
  potential issues (1 High, 4 Medium, 1 Low)
- Patch 7 ("HID: hid-lenovo-go-s: Retry the device query when se..."): 6
  potential issues (1 High, 5 Medium)
- Patch 8 ("HID: hid-lenovo-go-s: Fix the OS mode restore after..."): 7
  potential issues (5 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 3 and
5-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101084032.2345=
285-1-derekjohn.clark@gmail.com
