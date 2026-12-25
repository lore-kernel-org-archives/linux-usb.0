Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178526;
	b=Q1UmXfdQ5ix10sm2isZFDfpPH3C08qPqyTQA69Hx7DvmaZI65OntGG9zOjXqNbd3jfUF
	 2+6EP4ibt16MYVWCRWTAIpaINRxK3kDAoni7NZ0BI1oSmfg4lHneQi2o//Njqh6FYc5Il
	 OaTbaZ6BWyMAXONf+jrO/FA2RxJSp/KGkv2yUuKSRuSD5QctCg2OyZ89TY0UbupN516rH
	 03zJbzTwFEecH5m0v6rp8Sras4moFZHDM//denXxp2vI+SZISO98SeEnRrzfauUG4xp+m
	 5yIUc3Inrs8ZZjEjcuyngnNn1ZQrI6kSnK2Qpml68saLW4tdc6XeUo+lbccRfUDxrIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=q3fVvDvtqxCAfDWXxoGpKwYOL3jch/L/FB74w1s/QZI=;
	b=pmYYJEA/gl/7DtDMEO/QVEAuXrApPam0GiQVn+Jjpo1HK7FRQCwLw9m0fQnRpzXNYa5T
	 Qbw3xjV6BOvXCKTbssFcbc3viZ0VPkt/oL5NR5JWX910wQ5Sj0mH8to4CwqZsrON9E1E7
	 70Kk6TpEQYTyHTkGs5pAmK5ijV49bRJ+XcD19e7nsQLaCHlfoIM5JsVBvrjV0Sad07mKW
	 LFE6k3iCwG1OA9ACR6D7u/+0pRsoTdKyQHQVkULga49ebliMeiw/jE+aCBojrscSKi+Hq
	 94A5Cac4GXAWSinmmBdIlcjWRyxWuFZQ5um0dWKWR5w35x0MLNya1zS8ib7qLuIr48Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rohithkollalsi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jnELQPGX;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72A2606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 06:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rohithkollalsi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jnELQPGX
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5804db92640so3783457b6e.2
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 22:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798178524; x=1798783324; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q3fVvDvtqxCAfDWXxoGpKwYOL3jch/L/FB74w1s/QZI=;
        b=jnELQPGX5bQtU9q8NW1YXWizv3JAf9vZqd6lMkcXu5pVIdpJKAUx0sCfaSz7D4v0Y1
         DsDT1vCQ0xvJ0U3rNtEv1lbqVVBy4ciHN/IZRddlFHt+8+6EP4hnAncI4jJKnTvHe746
         czVEpVefv3Uf1dxPr2DFKiABglTldv+zxMJJ5hFxbTSliPuFDIDWR9WqKzoMpiHUGXwn
         7gNrYq0XDvKX8/H9HyrwqkmWdJGEwDU6z19xDmyLsl14qvhufNQjlIcus9tzXiqFussY
         Fy6yV3kBc/UWpe7CEoBKV0RE5mja2Dv/NUyRM4C4yfEFJjyrdRqkXSDgJtStCqjYqxb7
         cveA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798178524; x=1798783324;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3fVvDvtqxCAfDWXxoGpKwYOL3jch/L/FB74w1s/QZI=;
        b=lXenezVggcfDDT5cXA9p4RQpK9Kxy9BKqpg7SahP0baE8jcZdYR04gKOvne4hltnzH
         ITBuaKWYr4FztZ+uUQKoqjdAOPhLbuBqqgrcY2OQe5/myDnwIxDMPVhOlIKj817LTj2o
         tXThStwJd2LiHeHShfHmxer+bKXSSswW/vlfTWeuWk76dtugOU64Hbl6d5vz2XEstviT
         HmjWGO3x2uQQhf0eql1iaQ3mwFCbUp1Pa0EiFUUa9ndkny1zIWl7vqmjwjsPJD4X/qgy
         Ohm+6WFBfwUpleNZKuGcmsmizVymdgKywo8NpksBejAL8kLNYrrfX6VWUUR/RXIQtpWh
         aB3A==
X-Forwarded-Encrypted: i=1; AL+hErGBW0JzXx4eqPNCJj71u2Ly9ZA563NbbwcLlL/DN4WRAVmsPSz+AWmEVJvfBnZP/ocKyuerWgyuZig=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMCxesIYs4cZG8dfczhQDw3tuzmsOAflnIA/iybqQwIDF/mMDw
	gDLTg0TfrNU9AbNR4cBJDR28nHb0HcTEUKhKKkkCJLUmqB3+wvnwzhKXbGKAckw1YfwUWVBfzgP
	xJSO2oUuFzwlXE86hVT4iYP+t0Qgp57/EhgJD4g==
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from iony15.prod.google.com ([2002:a5d:9b0f:0:b0:9eb:4203:8059])
 (user=rohithkollalsi job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:153:10b0:58c:f9b1:98d9 with SMTP id 5614622812f47-58cf9b19b50mr1775714b6e.7.1798178524376;
 Thu, 24 Dec 2026 22:02:04 -0800 (PST)
In-Reply-To: <20261224144037.1312-1-zeroxjacks@gmail.com>
References: <20261224144037.1312-1-zeroxjacks@gmail.com>
Message-ID: <18f469d73a5cfa50.3137322e31392e36362e3634.2b08ad.0000sendgmr@google.com>
Date: Fri, 25 Dec 2026 06:02:04 +0000
Subject: Re: [PATCH] usb: gadget: f_printer: return the request to the free
 list on disable
From: Rohith Kollalsi <rohithkollalsi@google.com>
To: Ibrahim Zain <zeroxjacks@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	Neill Kapron <nkapron@google.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

On Thu, Dec 24, 2026 at 04:40:37PM +0200, Ibrahim Zain wrote:
> printer_write() removes a request from dev->tx_reqs, drops dev->lock,
> and copies data to it. If the interface goes away during the copy,
> printer_reset_interface() sets dev->interface to -1 and the writer
> jumps to out_disabled. The request is then on neither tx_reqs nor
> tx_reqs_active, so no completion can reach it and
> printer_func_unbind() frees only requests it finds on a list.

The requeue matches the existing reset_printer branch just above it
and is done with dev->lock held, so this looks right to me.

I tested it on usb-next (190437dbf86e) in QEMU with dummy_hcd, KASAN
and DEBUG_LIST enabled, using a configfs printer gadget bound to
dummy_udc and the usblp driver on the host side. The test covered
host-to-gadget data transfer and 40 cycles of unbinding and rebinding
the UDC while the gadget was writing. I saw no KASAN reports, list
corruption or warnings, and no regressions compared with the
unpatched kernel. I did not inject a delay to hit the exact
copy_from_user() window described in the commit message.

Tested-by: Rohith Kollalsi <rohithkollalsi@google.com>
