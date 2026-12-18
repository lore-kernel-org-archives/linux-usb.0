Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797603443;
	b=DTwpPsZpg+ehvEHaoPhPgfsfTAP8dxF1p75zwEfL8ct5ZUhO0RFiuh11q3bjdRKNE7M6
	 sh/u7nnV/4eTEZWruRg1sywk6B3IX+p1hoU3iKpfs+jr9ESXsS60IGT+ObVnHSE3TTFjl
	 eTfZ7gmTIJm250eYuca0JaD5UAl6O2uKAot9/TZkWtv/s6uxYnO0jiTmshwl5AcsMEoO1
	 H5gJIaqqQ2KSdypq5KmEdQ2Vm9AUF/mC0aJp8KaSnHymvxDEeGHn6qMbCpH7ERj9OOD0f
	 rUpyr+yQO1rCIH/3uU3tNBO9OYnH5zo/PcaTLStsFrHBCRL/sH6uvd+OYv5oD3s8lmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XCwY3g5A5W/TG3nrJDJzi7+zUSF0pwTjEfONgFTHTUU=;
	b=AxvtR8OxlFK3dC/U8yqquwpFF9QdONTfmtZXhxcQGWaA/xHyUr0Qac60kL55vXJHgigH
	 d+pXLsOVuQpUzjJEA2SLEQLTnHhoPU90pnP7pQXP3Nqo0L3zLBKAITMvSMgWCryMvk/3d
	 YmEGFdnglZWInXS31FMFhhWlBpjuBXAvVJ30bl/blOPpDmr5JqjCMAvhz1D7OgA7HHgf6
	 jo/Ben+4Zaz3XxinSWWCwshg3vDChJUN0BrK1zMEG8Yh3JcBjaSiO5j8r6rv4CgjyWCHo
	 HmUF6+O+/s9PIFj/nZideePSgaLYeXi+LOJj3c85R+QMzrlnK8L4VMqPwwM8Cb27Kjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rEw4FUb/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAD260A262B
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAD260A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEw4FUb/
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1274040f8f.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 06:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603441; cv=none;
        d=google.com; s=arc-20260327;
        b=O7tabsTm3ZHUpWKYuEYpf2XKwENUk2OOGgsRTp66d5K6hlbm/HJsDa+9KqctANyBRr
         ls8+6h8oDywFtDZXVyhyBktMbwHXvKn/ASzVGPWtpbTdljqQF1fBJCwRbL8A2cDGWmu5
         muK8N0Dzoe3RmRxMpeK7yNGU0XhnJQcVUgklToInnxvyk3o/on3gWbCmwrlbdqEGCsHJ
         ADbifcGjBVoCn34RACUzqyg4b9ZlNNjBOKs6KBjS/IVrR8ZnSQJ9ltzo4tMInl4XPgon
         6CHyLNX8m6cPS7O50AmtV+/zkMAabCKOBwn580s2+7NH7mD8zywFkGZQwg/sPQO76INy
         1Nzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XCwY3g5A5W/TG3nrJDJzi7+zUSF0pwTjEfONgFTHTUU=;
        fh=6cANcQ+iOBV1i680d9N2cZx9yJ3rISPzHSK/gIW3ZJ0=;
        b=U7cooP8235pW5H2gQ8ca5QVSlzKl1/6amX0OnQK0UmWoydI4qgy8RdRuVapepClh5i
         jaVSdgVX+ixNEvCpISjs6XUIGMhVnG07GbCB6knzt99rporc9nH7F9W6A8tEAYByOOEd
         Vb2vmh1GCD7IxsFDmjo+AhRqgSJTR15/mriAz5ELqg3Qf1ghWsqY7D3eB1JOhrJK60UQ
         etbxnpF8/UhpkUhvlGIj/2+gMOKJi5smmvqYZrqgs5EWC3CRlYWWcnlFsASoK489KcRv
         JU+B5q/UFRkFiwYZO3reL4Hq891QchEwgaecY958s80MvIsAocrrAuI0am0gf1IGawbm
         z95g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603441; x=1798208241; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCwY3g5A5W/TG3nrJDJzi7+zUSF0pwTjEfONgFTHTUU=;
        b=rEw4FUb/OpgApk9+LAuDuwMKugrUeq6sErkW46VdNzcgF7vQ8MvFcMZ3w6KJyzD/pq
         6O8aC2LAT9cfxwY/tSHv/AqFANMvmBQIgBaPoJHL69fCDgFzwf8Z2MDxC6DZm/rB7kg+
         S/6cPjNLoXTGXMICTY0rIUSwOQcbUMAfezs84fQIESoVra6mGpx1w1ZwA9YRKhAAZuW1
         tA4BYEhBBJlkCw5CoOB+UA2+43rOun6hyl45rDlfJEtvmG57ANs98MIv43xcrz8Ols0m
         Lor/11x9osbY2NBmP5XrTbtF9wl0L42TEe6w14Octn4hKRFExTUx8xqCyj5WxDJhJhR+
         wYnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603441; x=1798208241;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XCwY3g5A5W/TG3nrJDJzi7+zUSF0pwTjEfONgFTHTUU=;
        b=1pDsui/aeiTC/25klp9VPSDbnbIfgrm+Y/4PBOx5SfFVBQBuq3/vK2jeRtTP/VmCNK
         ZhnhmC6c2sWEB++ALJMlwKzF0xEKkVBhhVY9d2GlfVCAHyCAqLhgvLWN8MzGIL0WaXnR
         8VYAw0CY9sTNGdZGQyOZaj8vnaNTkxgrpHzQKo20I1K1EZPfoyLTH5zSSOc2+TM6/Bcp
         ep1TWGgRVkhaKGgtuczbF4jmm02m0xmNM9rcivK4wRssyjnEIZE7lU3kuVbdUfnTCpwK
         005J8Z9IqLcnLoUm6Cjeu4w6OqKUc0AbBRrN//Y5+7RWNXU5cr7Mu1o1xFEOk21yezLJ
         z0/g==
X-Forwarded-Encrypted: i=1; AL+hErHfYfRthn5Gvi/z90jV0rJVV2zcyjsS9xmVgnhwvTUCqma8Ucp5uWy01QgLCaNGkg5Q+G1977UxpIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAenKyQi/BvLZcyfPUzCUVkvIwFzOAHoNr8QbikpmusFqHapFu
	OaGIArLIcfgwzH/iGPUehE4UD5i4iFgibwyFLSIJPndEM1sTfSOmxhFZxUgNOQ1nUK+pJYZfiqG
	D8hO+s/qfUYBlLpmGoPVsafeH51M6pOY=
X-Gm-Gg: AZFdTZdb7Mg6x5mQdQ0YEw8LU9jaKbFbUp8DpK5beSZneWR0Kpcn6+aCbe28KRNR/i6
	7PXpQchnU4LeZCIOFEKcw6dOutDZav0/povzfRAXD5PnG9xnSgwk5AsXdzyMjMK/ntkfULtAggZ
	Bu4n9pScXM91OJdN9MS3+W4kaAXRIf6gAcxw1Dz0qa2N08/NoRPT0p3Sbd/AHtcB/j8RnE/jhrM
	4QdUsL8h6Cn/cWZd/8zbcRMnav1OQ4MJ/b0DqdXSV9ML3Pjnjnl4tNELE0y/1GhXaOPSs/W4I+R
	GulQ028TgLlhK+3YoBUur6bySKLcJ3/kcz8s7Wx4TpHjUVR3lhsFbJLXS/xQ9nzTQIGq0WMONCp
	DgF6k7j7FX92A0Xmf9dy9nx7POE3liyfQCTOawhrBSR/7dac/t7mWjoHTXjabgLzKoov/6XkjIM
	XNgvuv0qPCbigDEFfcCDlh58XSLWdE5qiI10/iFg==
X-Received: by 2002:a05:6000:26c2:b0:4aa:2afc:e63c with SMTP id
 ffacd0b85a97d-4ec1f1aa507mr9268501f8f.38.1797603441127; Fri, 18 Dec 2026
 06:17:21 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115609.384-1-charlesyeh522@gmail.com> <sashiko-outbox-253985@kernel.org>
 <CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
 <20261217002821.6c89442a.michal.pecio@gmail.com> <CAAZvQQ66WtQJb2OMaq+B1VOnvZU8eq7mpeXSPtkN_kJQBSL2Ww@mail.gmail.com>
 <20261218110541.143cc6ec.michal.pecio@gmail.com>
In-Reply-To: <20261218110541.143cc6ec.michal.pecio@gmail.com>
From: Charles Yeh <charlesyeh522@gmail.com>
Date: Fri, 18 Dec 2026 22:17:13 +0800
X-Gm-Features: Aa3M54qgJ4fzLeBDR_MRzYo_FkjWYuuchF_3S-hL8nkIF71dqSSrDyDR6cK-nL0
Message-ID: <CAAZvQQ68_S+jo05Ux7Vmp6o75Q2oZxPobgHBeEgzi61HDu4oqg@mail.gmail.com>
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at 1.5 Mbps
To: Michal Pecio <michal.pecio@gmail.com>
Cc: johan@kernel.org, gregkh@linuxfoundation.org, 
	=?UTF-8?B?WWVoLkNoYXJsZXMgW+iRieamrumRq10=?= <charles-yeh@prolific.com.tw>, 
	sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> You make no mention of host controllers involved, but I suspect that
> common desktop controllers have been used, possibly several different
> types, which would point to the hub.
>


Our customer provides MCU firmware update applications for Windows,
Linux, and macOS to their end customers.

We believe that most end customers are likely to use Windows rather
than Linux. However, we do not know which Windows versions
(Windows 7, Windows 10, or Windows 11) or computer brands
(such as Dell, HP, or ASUS) they actually use.

If an end customer's desktop PC has sufficient USB ports, they may
not need to purchase an additional USB hub. On the other hand, if
an end customer using a laptop needs an external USB hub, they may
not necessarily choose one with VID: 05E3 and PID: 0610, given the
wide variety of USB hub brands and models available on the market.

Furthermore, based on our current test results with Genesys Logic
USB hubs:

A: We were able to reproduce the issue using a specific 7-port USB
   hub in combination with a specific MCU and a specific firmware
   update application configured to operate at 1500000 baud.

B: Under the same test conditions, the issue was not observed with
   the 4-port USB hub we tested.

Although the root cause of this issue has not yet been identified,
neither Prolific nor our customer has control over the end
customers' operating environments, including their computers,
operating systems, and USB hubs. Therefore, our customer would
like the Linux driver to provide the same validated workaround
as the Windows driver to reduce the likelihood of end customers
encountering this issue.

This is the primary reason for submitting this patch.


>
> Well, putting this in the kernel is for Johan and Greg to decide.
> I have readded them now, becaues it seems the review bot has dropped
> them from this subthread.
>

Thanks for your help.

Regards,
Charles
