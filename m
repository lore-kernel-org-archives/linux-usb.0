Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B3A606A327
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 21:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B3A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nlA1c+M5
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so921905e9.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 13:30:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797283806; cv=none;
        d=google.com; s=arc-20260327;
        b=ApS9uFdQCfMtZ5NdH4K+fimqRcew6INLjrKHu+2eokEbXMm7yhF6741YONX2utBLnX
         fn+KyBbtO20SqBY08jQxlueOuSj5yVuMX4Mevwh5+tmVAuMRhYZbOGyjH1UUxUqJGBYL
         dmyp6JAL8KhcRrVbKCpaTgvj32KLrbMLcMkmvN+b9M6ehpp9U+nJYQ0JRZ+Jx+n39M3/
         zRd4CzP24CQjmiYGBKMELgSnqkjJIAmBgxn01KZOEleQfipkUyQynnXGVGjW5vAAROeI
         YFkaXYi4ZyyroWlQYysRlmLfYn3GqWq1bpvPEI4Wc8nMZXKVL9ij+qINalw9Hj3hETz2
         DLNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SO+uV+1W/SrljLze34JB6BxKOCZ5Oy3Sa2y+mk9VRPg=;
        fh=4fUIMtKs39c4M4kr3M9sNdkuByI5PmIXN4GxfINzokI=;
        b=sgA/c7vG10+7OFHIjRLetJScNwH7rNyePDZnpLg2pJGXZMMwP8cfHXYTIXE1GtQI+H
         BniApzKwElT6msos4IJf+fSM2jQ0o1cD1Hxx9GTbStNyyOTSqr7ZNbZS3MDoUGTluvI8
         MHiK6zqwBl3RPcgg8/QVo7mciZVGuXgoQpJgypdqxMahkhzF++oNHZ123JFlprgJMcb0
         Vl5gR5a4rbeG8LQOR4fyheRB9lCkbaxF/TjMGsghsvLLsxeV99YRbcRSXozXxCbQM7ry
         l2/x2EXywHtS8vq1FCh2JMoNlYmhwM/zBVEv4Z1SO6HILYrZ1Wf4bDsJJMIR4gOlCA/4
         xEkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797283806; x=1797888606; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SO+uV+1W/SrljLze34JB6BxKOCZ5Oy3Sa2y+mk9VRPg=;
        b=nlA1c+M5PA9lsuGJ5mgafbNmELwjlO208BzqTvDOt/xOq7/KofJM/7MVTK/uCbfmtr
         8iNLYjufUTU3HSfybVc4ydVt/v0N6z3v+h45B3X89SmsVpx1ZBt3Q+UJ6bAKZkUB13m0
         lZ9mUb+UXDo/YsXUlIXEktiIZLXanazbc+dfB/EIwOEqL7FgBzsjAI26x4cZ8DEP0YWw
         AcEPz+7uKmYxYXNEhvUHXoeMQRXbdaQpntCiXyvxvSzNS3hP3lJ4w4Y9fpcDzXc6t0D3
         BTlUogNqTwjr8wHosJ8h6cOPDJOPu6IIOHCYksV0p7g6MZe3yJaCBpXRZL1FceINl/yY
         +DkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283806; x=1797888606;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SO+uV+1W/SrljLze34JB6BxKOCZ5Oy3Sa2y+mk9VRPg=;
        b=A9OQnZr5yxBKtfqfehZ2uOw0sRky5SZEy4wz/XcN8Df3uQ8u8ZDOTdlbhpUw95x2P4
         64hbnfVmIgZgOVQgBGFeN955IZep8TAFKcjAEduKr/bR+9n9/wmFqIyuMbc59PIaRQr+
         zEHR+NFjvJRpaRtIbsth+OP7rJDYE87Jmus4h2RM3GHXIhDBI39xYL+lkSEhynwvmuBl
         e9vfrwliVIhZy6JW1ZG2fmzFIr3GPTUU+89DCK/+GZ30yn+S3Q4RkPtldKqAVatl6Ulm
         OfRPbgNCJL5fLBONyuBAXbtzcloCpQ1iuQ4Cd6RvBikqbke298WbsBni9qa0BUBngoEv
         7V0g==
X-Forwarded-Encrypted: i=1; AL+hErFzVVN41tBvdZtXgFfms6bO3ZPF6/QBobgxen2TCkuKqsrrVxeHBGmEbtHMJtJDnUx0g5YRZrWGHDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CcXKbr63voYIeCiy7H75YmHob+9SnzFTEEs0rQQebF8I6HCmj
	k13u54wvpt/Beg3r66/YTKhB70pxNfALaCei2za9H3TRJSzOO7U/Nmxp9sB+zPPqMPYEsCaYTBJ
	ftt9SHYb7AGyW3xNGHLWRfp9n2tbGiRzBiSMAjrfP
X-Gm-Gg: AZFdTZe1criZsNwlByRrLZ5fXANqIivf0MzVqk8OF1EwMaVTMfjKqft2J3pY03K6FoJ
	f5jc263I/aY52D2bmiJcxIA+vwdBeJUlbYibm0h5kO3BLZtO2zATLWS8DVADsV4Hj891kijwtLZ
	e8L83lMBs0PecbPKgDMID8FFzyvqCJ6MpPPIpvIx563yrirRh9Z8BQTwcm1uw7ncLH0JbA0x1M8
	mnQe2Kvh0DVshLPb6ijsFYLqf1yktvG7WN4GKuRFo/zlv2pgk6xePMslWZSfdQPOxTxRQt00NSO
	JvfzirJhfJqW+hF3XYsJ34kJbF2KPLYjsp60FQ/wq4rwOewsEyQdFEY7X0NTjkZRPKldpXX+9l+
	LwJq5NMpbh3FX5RuhSJ8/JWxlxAV9jlHtXvydEnSUhxhGV0mbWYs5nitAKwTry0IUYHebmQPB9O
	DmbYPhRt8CErvDXw==
X-Received: by 2002:a05:600c:4f83:b0:4bb:5c5c:8130 with SMTP id
 5b1f17b1804b1-4bc368754a5mr131187235e9.5.1797283805322; Mon, 14 Dec 2026
 13:30:05 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204012637.2469388-1-jthies@google.com> <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
 <CAMFSARecv6Q5ysuwidU8Cvr=05aTyvZuLXu9+1dA1zb7EkGq3Q@mail.gmail.com> <CAMMMRMea4KRVtokHJJaFp0XkWKwbFJC=Pq2qqwdmpODsbK4JOQ@mail.gmail.com>
In-Reply-To: <CAMMMRMea4KRVtokHJJaFp0XkWKwbFJC=Pq2qqwdmpODsbK4JOQ@mail.gmail.com>
From: Jameson Thies <jthies@google.com>
Date: Mon, 14 Dec 2026 13:29:53 -0800
X-Gm-Features: Aa3M54rdaovN4mZPd0a1PwgtRRvWfK6wKVIAMzF0DB2aghm6TfX28OKTalX5zfg
Message-ID: <CAMFSARfeNR=CeAzVNELQg06Nuui5Hx0c2kTSedF+SzpN3eNmLw@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Benson Leung <bleung@chromium.org>, mitltlatltl@gmail.com, 
	yzddmr6@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Andrei,
My concern is that the store to ucsi->connector comes after the
unlock, so the unlock doesn't order it. That said, [1] puts
ucsi->connector under a spinlock. If that lands first I'll rebase on
it and drop the barriers, which resolves this.

[1] https://lore.kernel.org/all/20261211161608.1773-2-tvlad744@gmail.com/

- Jameson
