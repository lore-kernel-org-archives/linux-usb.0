Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027463;
	b=3S7bp/q/GfWMw7TIZ8jOFA9xEodMYch7Pm1fdU4q+LhzRYPgyj+XXRCvDo6k5zy/aFdk
	 SZKNlO0MffO3g/EVHJIYwSWDFGTY+F0ws/1c4IoLM3dV5LsxX/fU1NRzTanU1UEL5rihX
	 qqZq2x6Kdo4noSHLrPDqsJIo5OnlXsh7vUhC5obhr9GoZ/6JfMVn3fcprFhwm2fBjIwnL
	 ia5REK2etc+soJ59qEcPv0fnfKKU0ax+UOiZ+RSQR3DcXQ3KdFl0WsBuLJPXcVJEH65bR
	 Xf3SvdP4CchdYyHlhQa1AYn8BvQL1pZBBLy1pahGGAl4+WoTfYB+mfCzKKZyPYuKzwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0TgQ474dT9BG+qtLui3lqapBONUCvfeuGdQU1ZWkQO8=;
	b=sOCqLVJ9I+FCbSgFIuCs4kOMgJI0yo+5fd9pDmri8mISvG0i1MAwaWoR1Nq+fK+5VBLq
	 CGIVh/xpSOcKPfpAx3PKc/Pjc7/dbf2ftWH3rVHS64Sfs6z3L/Ij7WClm9l5miTCL46Ex
	 ZCZ3zmQ+LJ7MMOavPJVDvIomEPzgXojS+rhX7LCEOwQVTxyyqqEMAkErokVJ9pHeqVcAN
	 nQ5Wc0/NjCDTtPML+tRM1oEGQNIu9aORXV/HTwCJPn1EbCV8Vfm1ZDXcyfAubs6aHIKI8
	 zCjKS3zXI4zfI2TydsQxg+6LEttpNDMN086N4/F3LO7h4d1LezbAGyhW8FriWBSFeWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOM+v2lE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0EF606A683
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 12:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOM+v2lE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93AE61F000DA;
	Wed, 23 Dec 2026 12:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027463;
	bh=0TgQ474dT9BG+qtLui3lqapBONUCvfeuGdQU1ZWkQO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cOM+v2lEg28ss5+bf3Yt49mzH2HFqiNDsROqeRdGGUEByK4cnKUMlGjbFJSGFEmD6
	 pxdRuQqgV8aYLe//XJRf7173QC4qVUK2ef/Z42EbTqK5AKd44X7ggY77czDlbo6MYk
	 dmUUvuIFZZcKHqJXi8iCR6XvcFpVtdag7LRHJ+EBGgoMR7XQFEklaPtbtl1DhiGPOL
	 viTTqx6jUpFmnGTxtcpsXOWHcfqDMNYVCQM/awNtUOd2dpYBqLjhrsQp9VC2lHDRxk
	 vNcJGC8jXTHcT7nWKUTl2GE/cBqX+uscFJN9u4VONb3FcADnnClYXJFbtC090gdzBo
	 wxwjzFMSrD0mw==
Message-ID: <sashiko-outbox-286046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during
 system suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Tymoshchuk" <tvlad744@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <cover.1798025836.git.tvlad744@gmail.com>
References: <cover.1798025836.git.tvlad744@gmail.com>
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
Date: Wed, 23 Dec 2026 12:04:23 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: typec: ucsi: Do not run connector work during s..."): 3
  potential issues (3 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798025836.gi=
t.tvlad744@gmail.com
