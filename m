Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164072;
	b=YVoSHs8Ov77tCuJz+PYS0e5vbF1eQnOJ3OGusdbxj4espd4PBoIug9a/z3FeIueEVhYq
	 R9ei/559wJM4mGfOb5mz2ezKcQzrgWUfnqp9K6AdoEHm3q+mueVy8sk2O4lv5gbyZwWme
	 Hb8UzZYivjXgAfACxuI05Zz6DKr1kIl5h0oPxOZyI/QDusj4r9AKSTCBxR/Sk/AqW8Tq7
	 Q3TM5XPHkeohpTlvUcu5a78Mxk2uiJyc/z0CJAJ4It1uzJ7ekxKApWM1cCrSY7oJKvfL0
	 3CRgLf4da5b2EoRKBgr2MjS2pvXdNH6htL2NDNtlvsWsdrmg0Ho/rWEritKIGKBr+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=61wBFh0hGk/fRR3SG4G7yaf2iXZ14jtUwiEg53kVuPo=;
	b=YzUJpD5cUHGGJ8toCA0O0CQVPRysPoi40qpGJgtt4SOAcinZiNJKhKzaUIMyLH/l+xt6
	 XjmTZPoATZFKYo2h5HhiZSv9n1qUGgNTs3IvA0S72+GtIyuVe1EWhh4MrrVoB0HazX2Ty
	 pNCRWv0HMTNq4lH4wZ90Ks/sGGqTh6Sy8q9hX98CCbkTcEPQUTECWD8r/j5Q5TGXtgiIy
	 o/9Qf5rwcr0RdCsCHkmY168KsxQInKTDEYofUVladhvUG5iaUzBjJElmSXTRp1ZTZa7m5
	 KsX84m+JJphx20fgAOT7+0DtE4U7t3OxSQGZCClP7H/BG83BXOdTo5isJcyyiCZF0aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTiXC2qN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF70B606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 22:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTiXC2qN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E8351F00893;
	Tue,  1 Dec 2026 22:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164072;
	bh=61wBFh0hGk/fRR3SG4G7yaf2iXZ14jtUwiEg53kVuPo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gTiXC2qNGogLpWXmMD1Zf+AzXu2q2SPuwFMtlNLJtdvOUI6cpZ56BCRtEbuZmqi5y
	 hVC5vNf6IHmwbqmg3sQyzoDEktZit0/seLy2aKy+sO+xzSHEtvEF3GknqJr1AvF1B+
	 gkfiDlg3sQzv1H1MIrpfaalplKq6JhKoJCN62rUlxfLyE8so8lpv89eTg9Ybz77/lq
	 KVQVuDKGLxvyUI54poU73ylq0mLVcCCqCBxSfqaXklqWa5SUF4DyvzMMluQpGmCg1/
	 w3hkIv22NL8W775zO8Gy4276FjNGP/HTJJCYcJO2sIOCrSjpa+Cuv4j8eJQadk4koR
	 BODobQtDedtIg==
Message-ID: <sashiko-outbox-244346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/4] Add larger page size support for USB audio
 offload path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wesley Cheng" <wesley.cheng@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 22:27:52 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("usb: xhci: Allocate sideband ring segments with dma_..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-16k_offloa=
d_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com
