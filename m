Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796103523;
	b=D45WmToNEmfvbY/4n9aSisPiFlwJrK0lG+pVQ98pJO8dMGabbEA5HDXRvvEVr6Fe4sye
	 XOqktND/E/+s7mXiYgOjfl6LE+q6KKBmez/9w3T1dBr7CEBpyWocXxdLGaribHrUoA3G1
	 lJ4q1ZDYrr3Hm3Z8NpnRsGzi8S39tGwQqVwR/C5zcur9CT3+s+ntHn5EzNL0ETFnhcYG6
	 gwahQTafuhybNqd+IrSi4QIGLLvaAeRMxknEut7Tjsbi50T6LhTBU1aNqnsMqjhfTx3VQ
	 BFiofUHLeU/tjs1fqPf0uabO/UyHx+ZzooVnCp32tC+0lsdbUV4dSL1h891JaGv7lig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
	b=UZ6r19Wir9VAhVE2y6sMvNlXx9WGPrcp9oJG+M44Y7F/cBzhvjPAaY0xM7kH/c608Tc2
	 x6RuEv2Ee1lIFm5Re61W9en0IpVSLvx0844Ydtj2YwAfw2119ceMMsGYJidJ0W66bQxOK
	 SRGEzjMspvN7mqlR6ZhJ56l6pstADj7tR1CHpAqXkMpnrAxBPyoNiWich8KifhkC4BmKA
	 2oLjgleoUlSErmTf0jnXXGeH+QOXC0U9h8TUQ+l6ML8LMhxjNhUa9L3vgToGhbwy7mvCM
	 7UNUsDnqahXXF2d6q+DsI40pPBKKfMjfRdWesxms0tfXkpxzs68SO7E+EBy1k5AI5hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YglxnHCz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC79606A329
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 05:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC79606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YglxnHCz
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so180372e87.3
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 21:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796103521; cv=none;
        d=google.com; s=arc-20260327;
        b=PwWebUdbqkJ30QVa4FLD/Bok1tkf3SK4sHFj1GQ1v067lRKYDs6dycPKV244VAbZp2
         ILum3hP+xgfev2bJ7XpfdyPSjChjvc9/8G9c3isCbNexJQH7D1+nIw2T92UGgaSCCr7v
         TvEyen3fy29NdDrsPplULj84lA4WIAhCazfFPpvp6GjVg9MNBL41mKanzfpB01FG6jT4
         DWs1VNZmW7gmRKH/0CviFT0qqseZpdswXtFpRfofIQKV1aZknFyaelpfgZYyRb6PWe65
         th1/sH570Q8r8SJu8dxNXNwNMqgKoNW6BRNdWNkQvUxL5GkbId+ajKOve4SEFXB7tLkd
         MYiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
        fh=2BkL/zYZJbsc0io2fVjstSQM3YbSzZQIvxV5H7ylpuE=;
        b=reTYFOYRfqgG4ICvn/d8H2MuO0aN6/idHef9CPZZmpfDviDpaa2GdzqDOpRg3CobvE
         wnl9cO3SS5XFCM6ceKMMFQ8RsdN1ckncJtf0FBYLfmxlytoAvuUUDB+yxBkMQnN2Yotn
         muh7Vsl/ObKcjU5D9xN/QCDVEyj0wRAwbbGPwUd1LfsjgBH5bVB8a7IKDatrJsuls4fO
         Q/oWIzsSJDWlWL3nOUvOva2mgTDoJeBJ0BUrVEGiY6Ftofjyb2RmjV7olm9Z26WTvoWx
         +yNXJkAhzD6kFOzLgPS0WL24jxzSAtpxBKfTtay8m5brd61f9/ohus2zn17NOkTTIxgL
         ao+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103521; x=1796708321; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
        b=YglxnHCzx6kWXQx7IerpJzi5s5hp5yJ2ah8v71VnCypgPOUqno6rRJYYdps4PoHWkT
         s3jGBXWz3BqwQUsOKoB8BDVFzVLgh2x307qwc1mXIGNQOPbu6GdnJN+UimaPKl62jzsM
         AIHch1eoymg9OfS7sdS8RjFWnnKllcA97fbKWYBc+I88jb1ph14+e3OKZ7yny+UIp0Aa
         k1o+f1kDe6kScmXVqZzBKPlYtM1FCWWSR8tUDPpAfVAC6mYBDPfRcWret8wpE0s/iMcU
         v5xzIBu9Z2FW7klTJOcMOAdjJuBXYjJXeB3seAV03IPIIH8BBNJmKtQia6Tjez9t4jiA
         gi8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103521; x=1796708321;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PJnXiSISmrnXnnwVhguZm3HDZ/gnSwQlfi1VXAVhrgs=;
        b=emQyIG0Nwl6+aUINVdVQJ3N0eCefVTFY3UIEhkZjYCSE3Av4woOijUw22r1Fi/JAeb
         KF3dKHWEhjZmBZO5seHIKH5MdgL2n5xCGtkXFmSC0/0W3eaF8xwiBfqG4ee1buzCejdM
         eMdCISGs79Qh4f3tJ4PDBJBnHg60otguyYWwD1cbTvG2g1giF+3KRVlqXuRMSoHL7Cgo
         J6QdFmwgKMLfeiOr49qhpsZ1Rj5Q8UdZp+RYTUlEx5bzYFUIqczrhOFg9WliF2Egmla2
         3s/Onp0mEnulob5fZWhWc3Tb00FNN8266U+hCU8vIPo8RWGC9f0KHtZZ/wRnryBsMHGc
         R6/Q==
X-Forwarded-Encrypted: i=1; AL+hErG2Wn//SwivDLcjWfAF24Gd8DQ5FUa++cfA0aBNZ4x+ZnAxynjQsgdxzbjlRhE2K15Fs0LTxD5pyWg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+99EfKbMEpuVe3/XN1jcvX/kFHrTMsqfQYb0QUl7eHlxdq506Z
	wZ6ZGMoKzamJawoNCJd4qVaaa424NJbonNGyxWkGxEKPmbneqIAi0bSFiqhxsNXEXDjxnTETQ3/
	S30Yz8LFaxs+yjOciYB6D2ELN/i5CaZ0=
X-Gm-Gg: AZFdTZfnlDOR+ejbpiKhr8br/2s07x/wOZ1MDjJ/WJMcMEE+jFiJfdTOWQBUUsIhZsv
	IMNddeD1zgTnjYdQQrwC7xvjPNUeMVSf5zZqN4VuFRKzVLFb3kGHGAUcThtJ3ouAMC2IFpOEHAA
	E7bbmMTuxfXDN0LTBH/v/ZeIa9fvkLnVp7MV0laFJfzqT9UZqSP0qQ+PmraZfBYYOt36IB4tr53
	vqzPXKUomBccHWkihV2cI9MwKXZzwv25SetGhtGP/cV1H3CdWAOdD7m5Hdqqj5tHRb/YaPqDUU2
	o78/CHdPGMfOd+74/hzQGlqVA6jBbbjfrJzZG4zkrzIz3t/xUR7gCYy9wB9FUQW+qqZjSuGc1c/
	qVsmvm4BvINFt3YkAr+LzxcmnFY9F54NEbv+EY71DUm0SNelxt+RSvV9QuM7XIch3E8NpsHZaVm
	91U3eG2h64fmKRjdtVQvIXRn9Dgj8c9ucoNaqQnuwP
X-Received: by 2002:a05:6512:31d5:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c1bc6b22b3mr13109791e87.2.1796103521322; Mon, 30 Nov 2026
 21:38:41 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130144132.619573-1-chenyou910331@gmail.com>
In-Reply-To: <20261130144132.619573-1-chenyou910331@gmail.com>
From: =?UTF-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>
Date: Tue, 1 Dec 2026 13:38:29 +0800
X-Gm-Features: Aa3M54pC9KtWLDm1EDbtRSHU0cKZNRoZiqoAtOgiT4OHgBML3CxB_jNkuYee1c4
Message-ID: <CAKspUhKS8=PAEsDjjWeH9eyZ4vD1KYyS6vP_m6NpKTULtZfsRA@mail.gmail.com>
Subject: Re: [PATCH] usb: dwc2: Skip HCD PHY setup when a role switch is used
To: hminas@synopsys.com, gregkh@linuxfoundation.org
Cc: inochiama@gmail.com, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sophgo@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026 at 02:59:03PM +0000, sashiko-bot@kernel.org wrote:
> - [High] usb: dwc2: missing Signed-off-by trailer in commit message
>   above tearline

Right. I wrote the notes for Inochi into the commit message itself, so
my Signed-off-by ended up below the "---" line and is dropped by git am.
I will fix this in v2.

> - [High] usb: dwc2: skipping HCD PHY setup in dwc2_hcd_init() without
>   DRD phy_set_mode()

This patch depends on Inochi's series [1]. Its patch 2/4 makes
dwc2_drd_init() and dwc2_drd_role_sw_set() call phy_set_mode().
Without that series, skipping the HCD PHY setup leaves the PHY mode
unset, so this patch must not be applied on its own. I only mentioned
the dependency below the "---" line. In v2, I will state it in the
commit message itself.

Greg, please do not apply this version.

Inochi, would you like to carry this patch in v2 of your series? That
would keep the dependency in one place. Otherwise, I will send v2 of
this patch on top of your v2 once it is out.

[1] https://lore.kernel.org/all/20261110070627.217946-1-inochiama@gmail.com/

Regards,
Chen-Yu
