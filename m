Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393035;
	b=NyueZh/PCuUBBm6makLthyj78UHhTgvlhDGcDF3NM95eRixq/VRaUC8stEA/cfX4jYtl
	 Vag3vtjtt6fF/T5tnhwOQrYG2nu0bv1H94ak2tWk4uLzwNwHZInxwfAGYozeKhv496uU9
	 clDIFcyYaqs+ps0Q5fPJg0E0CWW/XPekx+vi143AghGVbQlBLi/ZpAzDT0EAxyb/9jIMC
	 H6vN9zFoOJtjLTimaoCRVUqxtPp3X1CfMfaFochHCaShmJpXzo4fYI4WUb/mYe84EFG0D
	 hQgyLbIn4VbfrW/2SHbLiTVuSrskKUoyz73dP2a9sPzM3yP4tNBrGsOq9+Qje1HVvDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=gIho9HSfl4yDa1psi9BGvCyMhZa2eq0GbDZYVDzqQkc=;
	b=MV2Yf958FVZFSuTfXmuSFHh5kQ5ftPOTxqGI067tjEypCgg7S9AK01Bdt76kL+8IuH8l
	 mQw1oV5KlzGdRDosy/TyNHzXdyGTxZRqBov68opnskY4CN+X1UujuM+WXJoikFbLdJZIc
	 2ariTctWOMq6gWHVsV31xSixMqkC4yHrKE2xzbO1+EECUvQXLA13/jl4EfW5GfaHDd9HQ
	 o1K7ajJsTXNdIn70rSAS//vt4tHMLBBue9NF+uEdHEGaqPr3P29opG4EaenSPi2m+iCkP
	 1u31EzmUqBRpMr9XGc9oJKZUK5zzJiyW+YY8HHCF6K+FdE5g+MxbVpjbgZ1aJsUfV9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QMbczsy/";
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5731C606A332
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 14:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5731C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kyletso.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QMbczsy/
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b69d1f2a18so865693b3a.1
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 06:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796393034; x=1796997834; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gIho9HSfl4yDa1psi9BGvCyMhZa2eq0GbDZYVDzqQkc=;
        b=QMbczsy/YfEnslwAn4kfwngDlnRuNCLVnU2b0rl6p7GDPimVsgmPIb/jefIZnI41QH
         NHNQe81TfKsOmdcnw22G9jnSiSZ8Jyxbk4kgsuQj/2tJs6isTTWUBTBtZtOoio4TnsZ2
         2qtpDgPkcUNzmHha1y1kjyYz7FjBc5qgyG/irAKmH4e7BSnHT8edcVNacgRZbuLcL1bK
         fOs8Vp/uEwCwwOdnsZyCKjouOo+qA1aw8iV8CQZGKz9T6M/FWqZrxuHkS7CyrSrSznfJ
         mJJAkCuIxumsMZheDJkGMRx6C4YNBO66ysBB77x3Gf9O+Xqff3cxh1TJth0laIGb/Ih8
         5eDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393034; x=1796997834;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIho9HSfl4yDa1psi9BGvCyMhZa2eq0GbDZYVDzqQkc=;
        b=2Yw+1qCFTibPjey8azzeiu+STHJowzhczMYUCfpOcDv447g1jLdLX544ybgnjQRW4e
         U3eVvDvz+X6yOixIcA9ityQuWn4qRMgQdbfarqKvq1UdhVMah1IFWiy6+1TggkyZSzuj
         Jj5sbLJaPzpnEOpub9icftJE6qCd2S9GxtPhfklONLiq6n6ACxj3sTiPBV4wtd/CO5/A
         KzWpYkMvp+rtwECQZExgFEhwAsQbJhuPXaBhz7wML4Tim1mJgXmfB9P6mErGZLIder0K
         OUVDhEOYC7319jrD+QOAgE/mih6ngnfoeXffDz00sUu9vzS8/96o6C+lrdmYlTaFWKiv
         wexw==
X-Forwarded-Encrypted: i=1; AL+hErGMt9NsAD3imwOqwqA0zXa9WJXAuGgw/hvUqMLumwr4XIbjx13fkVjPQIjVqmfCZdECTEBnjRcyo3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z80oaf8WV8res7Cp1f0VgbZJn66ezKZdZD9INXyBTaDAATdP2BO
	9P24ZhnPZlHvs5ygzHyhvGUkYm9hz2vub/jgegHR0alUsTGcHYEnMNEirYygPaAVRIN9hA+sd75
	WNsoRY99CCw==
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from pfrg26.prod.google.com ([2002:aa7:9f1a:0:b0:89d:3267:4348])
 (user=kyletso job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:194b:b0:8be:8ef9:40e7
 with SMTP id d2e1a72fcca58-8dccc20b469mr3706435b3a.9.1796393034301; Fri, 04
 Dec 2026 06:03:54 -0800 (PST)
In-Reply-To: <2026120344-remission-sixth-d367@gregkh>
References: <20261013081549.2375441-1-kyletso@google.com> <2026120344-remission-sixth-d367@gregkh>
Message-ID: <18ee11f26aa7ad63.3137322e32332e3138352e313333.3610cf.0000sendgmr@google.com>
Date: Fri, 04 Dec 2026 14:03:54 +0000
Subject: Re: [PATCH v1] usb: typec: tcpm: Fix out-of-bounds read of the pds
 and pd_list arrays
From: Kyle Tso <kyletso@google.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Badhri Jagan Sridharan <badhri@google.com>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 03, 2026 at 10:41:05PM +0100, Greg KH wrote:
> Does not apply to my usb-testing branch, can you rebase and resend and
> keep the reviewed-by lines?

Thanks, Greg. Rebased onto usb-testing and sent v2 with both the
Reviewed-by and Acked-by tags preserved:

https://lore.kernel.org/r/20261204092129.3276973-1-kyletso@google.com

Regards,
Kyle
