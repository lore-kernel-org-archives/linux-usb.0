Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344978;
	b=M7OaGs5m1NNGLkSdVpfCb1fkvBfLrV8tX+45pBh3vVXIJceykM1wm8Cg5liy/WzPc69f
	 A6WvUk55+7DU7RjIGB2I/KUKveD0RR7HXfYR50kqx+bkfgTpvkkMryhxP0YFi6K8pC28h
	 aNpUkkGN9PX/PbaikOA9G7IbZmbyzwElCYurNpYTWCJmNeKDG4SLQwSKyoYjhj/5/K2E4
	 2fujBYDueHrpQxYp31RPGqUfJsW6J9hvbrPWcNJgTmf/Wigjf7bPkW8YZ+GhFRJTfeJlO
	 47V9+LW1GzeAKqAXo1vh5jcSqR3sKWmtbuXDHsxxN/xhDwcuHAKJSfVhpigriRdMCzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
	b=ehMtQ8ZYX52SHzkqfbsQklPim8m0dg7jB/WJFDZOir/gqFNJI2XaV31a3NSt8tn9y2lo
	 gf4QEShydtjG1KKnumFllpQFl7TkImT7ipHmalFzz8iqDVxQUhUoQvb5LgWWmYhbLwWwL
	 mUZZCDRC1UvorFSoLA04hyty5Hwp+E3N4dwkxyOR2L+HiaUIiMhdReyM0L9/9C4/SFiKH
	 dhx2HAzICpqVGPPbQbUgweTsRBee120bFTPifrYvyT5q4znorh+JuAzQKnQoW/Rw5Nv/u
	 4yIcZK1A2M/JUasrY2yQm8R1uAXD9mdU4guYTjgicegXTSXj+GQAG4XesWb+JRRg5Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ccErSBN/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2B8606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2B8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ccErSBN/
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68025ff7ea2so772966d50.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 06:29:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344977; cv=none;
        d=google.com; s=arc-20260327;
        b=LbUp26IMxaWMNA47ZzrYPf2XYLfYoZdXDpb6+hjHe6wVXOA429Z1Hog99lbaJM8x9d
         pYdOFl46YnV9Dlq8GAOhHj6FBkAD4MKYiSmJnEqjOpvsdyZAD8lMs81ieNLr4KcvqkcS
         O9+6YFsD1CIYiO/rlJcAxvMDWjEUhc/X+yAuQqIPDWu3L+z07OfNnJywkSF+61oJmVai
         FM93Fu/tdUzf2eAR2NQyOpZMnK+P9khTJHkyoSIEV5lfXUYHL7MIy6wBrlT4JZJsBxRu
         g9F0xg6Oi3BVOOzFlNB8feFInpx1147kqBGkOdBTFdN3n14VYbF7046BOSuhh1jVYOw3
         wVJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
        fh=Ly3aJG2LNnBX2DZ3HKkzH3naRE9hlWkB0INiQusanZ8=;
        b=TPmFq+r6mvl7nwXfThEoK7iri7i2qEDTxJN4xtfirkAaN/4tyG0iu7dRwMPSHTops4
         EBGyeWFlLQEj+7WVngDvmVyrWPDN2PG1HFZp/jbbQ7wv5yPYfBRt8WwS/WKlYTM4GTLv
         kJH9m8A2fWJHTQVRqhbMdejDMyvLUXdzx0QG2qO+u/E9PDX9y5qKUZt0ede/DCBdfts3
         Gc0iZRxxrSOJHlqUy6AZjuzXrDDrDrdisJM3KOHH57giW6nfh0rsvrfwPIAMLjFPxZF5
         CpsfQq+wzWvzTujS2AIN9hA9igjLx+YY+IvAZ6zfCEWUDXr5oZ9LN8Y/mV5oTjGLw/Dt
         KM5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344977; x=1797949777; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
        b=ccErSBN/mIeD59eYOqhCaJUsGQyZDL+ubqwnUCiHIiUKclSnkBlGVqJQpuFx/K9ZDJ
         pKR4dgraEZyrytPIwpLjbqbgaLNFlxa7Yxq/55B0mI1LS2rvHIQfjgOJ8B6d43KHUSnG
         LfRutRubZvri6bVwzEiQp/zuwT161rDe0tr8yNQzedvLGJE4f0cnqQ/r5EPW4ipSPCqr
         KJyJ4LDGOpVOA7DdNbvqjfRdJ+ct8bzM/Dtq0XhyWRv0EC4fBYipT1e258zzZ7ZS/Juy
         SsFLBv3XTpk2wnDlclyJwH0JGy5ufOqWPuAiz9GMfCMAZr/0pLgYl+Gg1Ex2fA5MloPu
         gexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344977; x=1797949777;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j8EnzSGyoQeEck0bWBRDgRSUS6/ah//cUd54gubywOQ=;
        b=e4tLpY6jNeX/CgLhiMe16lzosuxjpOEgI6KRKKf8/pN7p96D0RAGq6a6FDONvf+SMx
         wg74glL/gVpkFBwI62aJCcLra8F34l005BMMUXFaWO7wltHECDxIQBolivhEBznV1fA9
         xO2aZlwNN9FuF0k8XXI/XTcJE83yIdQiOnEfofAEosPCX22nxIuDR7K+K8bAWk3pqo8d
         mueYjbmutKPwZqCqLaiiGoJuNI/ijBpPlp/L5BRcW0cH2Lya+bdLP/tjMDuiP03q2NAU
         D3f0yW+rLorKVllbghTGEGQp/4pkkJZjWW8G+7wnOy4rQlhe+8uS099wcsPgSQt4eKgx
         va7g==
X-Gm-Message-State: AB4q+uEQtL0kMrUmEma0kR9coJU/Eq2dH+KjnBR8s3Wl4KGWtGdzsfaA
	zc66+thPmKa+EW+ZoDRlx66Mrv7Kyf7aEYD7IOemW7Myxxqhl9xYUmg8enzOXvW5Nx4JRbjDzYP
	wMhiQkYDm7RO1QBqpttw6miaqfikYLLa1TCxgFQ==
X-Gm-Gg: AZFdTZd5uScbzHHhh2siAFCl7mNuYvvOpcFBoCozYMdWAXErwsBmiqrq7OZvws3UpQ5
	0b+E8RWYDx8SR2zRng+0TvwbKV4ZPS4m+iSjN8+vn30XkDkgREk3DwmKIKfyxCdRvEthjGHTemm
	toDUOyDOoDcUzkImsiWxYrR2wCiS8uqAtPy5jLKX1c+FCNTMFIcA9bS39cCBn8u29V+ivtziGYL
	fa9RqhdE4OAr0ACRPd3O7ndKODFjXdjyFlDpqUuVzD3gJfoppRR8h8tU1+iC0B0e9+1Z/RRqpSS
	YMflcTOZkm/Yc2kDF+WK0g4ADcdu/xnKIB6a19oj/45ZIPKueKmMp/HFr99o0se4aqwM2b+XC0k
	d2NalQVF6NhyOOc/QyvYpV3FSheGsez+8eBnKSUk1c9ysiNFAeUHXDeyzVuV7WNC7Eiy/xlJ4r9
	4ZAE85X2jydqRFznqBrYJjGmKjWrCKpZyoTIoy
X-Received: by 2002:a05:690e:c45:b0:67d:e4c3:d835 with SMTP id
 956f58d0204a3-68093bf7b30mr833417d50.38.1797344977273; Tue, 15 Dec 2026
 06:29:37 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-2-b3c338e97f5f@gmail.com> <sashiko-outbox-270112@kernel.org>
In-Reply-To: <sashiko-outbox-270112@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Tue, 15 Dec 2026 08:29:25 -0600
X-Gm-Features: Aa3M54qdHl1RliTo4Tkw9hXB3kgjinU3HJc-FP190HBroiXW1RBzIIjVBRjC6Xs
Message-ID: <CANxy8ySJ6QMkxQcMx3pwYKRwj79m-XfDRzOmAuRywMmjomqEXA@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] usb: musb: sunxi: Clear the PHY_ON flag in sunxi_musb_exit()
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"

> Can leaving SUNXI_MUSB_FL_VBUS_ON set in glue->flags cause a spurious
> phy_power_on() on rebind?

Yes, if the port left host mode while the child was unbound:
VBUS_ON is not cleared when the child unbinds. It has the same cause
as your review of patch 3, so please see my reply there.

This patch fixes the stale PHY_ON flag, which drove the PHY power count
to -1, so host mode never powered the PHY on again. With it, the glue's
PHY reference stays balanced.

Thanks,
Rajan Y.
