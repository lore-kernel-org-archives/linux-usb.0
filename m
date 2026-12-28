Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440433;
	b=r19IKJ6mlXkPWOBTXoF2F+t9wEC0Pmz+7XqeQ8KcWckWX3PnIca8if600PiE2Qpr2XJo
	 GnfCEVfXCltezmOToQut+BSd2W27ZNnspliO+UUafJHu0Dlj68M4c4Wj3gIId/5ADq+EK
	 PNdWSB/RNhqCIKOOBAGh5gtiaqjdBQZjjItX7b4131jtafjdUwavqGijoD4AnIkbEm4ep
	 JnTpDSL6DdfELKDIHJy14uciu7Rfk1/jF6Y4VoMwpeU3vpKSOugXj0hCFYIZGDJrdJca+
	 n/JwK/WpIDyUr50X5l94v6bruScpCWo2OdFuN1056/HVo0zA9FPnWpFJDVd7kRS87rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=K3p+QdA9zpurtuXJP+BLjG9KDc7x9sIDZ01yS1UcQk0=;
	b=xpAWp/q5ujl2HWt4Q7aY1blZZ4Ld27yiU8oVygBhazoh+cBRIfhqu0sDM2WZD1r3zuve
	 XUgmXCL0i/hTkx7EboT3rgtPbT1V+RcgvkE7JqHFB2AANHqPenPlDh3cWrYbNScnXZ/XI
	 z+K4KwUMa+4pONeh7VrW+qis1UjdFTdk43XuklfyOI9I3G70sKPpra8w53VhOK4EDC9O5
	 a92fArkv/Llz7YDu1/Y0KGSKs78OGfWXbjR7GQyL6WGM2bG0Vbp8eD4oGtC/zHKpKyUdp
	 dMj5rpvGcZAW1WiEx1px1czHIsqejbFL9ZrqKqOh8eXDTjynZAF0co0Mbv8d0S7xQAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rohithkollalsi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ohmW/A/0";
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB777606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 06:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB777606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rohithkollalsi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ohmW/A/0
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-5166360936bso6237910fac.2
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 22:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798440431; x=1799045231; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K3p+QdA9zpurtuXJP+BLjG9KDc7x9sIDZ01yS1UcQk0=;
        b=ohmW/A/0WoxtExbd+GZhjZ8npe6Q2rPt1YOhIafiCVlnsirpTIBO7hN/AEwKybE/lN
         XL/nylAHEmdfCuOru6XvWEjUAQZDAms9j4S9YlriLI4Rc1ZIO7wGkZ5EMf6qzkQzcu7z
         5gUxEgWnSm4VLbBPqAhjWPYUaL13tIA4Q3Kuqyau8jE0tkRc6JB3bvP8e80KNyWw/fht
         pT0Y/WJanrcPptDHja6Vq+vrsorMG6FsgAB09yjOTgWJcsWMcpqWXVPJxkDoy7r0r09+
         rXBJ5BCO9AoH11kGcioULWHV+UzSo9c8j18LoqEuW9f9ahiQYM/ol65OcGqrxEjAc7c8
         VDSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440431; x=1799045231;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K3p+QdA9zpurtuXJP+BLjG9KDc7x9sIDZ01yS1UcQk0=;
        b=CPWRfPJrKMu81ZI39qJAELg6B/QOU3GslCBzA/0kzUVHV4jKKGQtwBH0MgTtgZmNfM
         qtpaGXwoDgXQy3DUXl92cvBGRBhGVgIyZv+V2N/17EwnaMYwJHTtsbf81ZDimKClu7Gs
         w0VGanOj6k9zwmrUgSdI3QyLZwTsOKd6HuJgLMQZD57725aJVsqhqWSqGarX8Hu6j/S3
         9SWqWk0NykDGXk8EG3hwl2pLZ2wqoqaUplAWS/2qIyr3mzYKcftsiUkDEfk183o6rK/w
         ntwt7uga3NphAb9mNCcNPgHncxtndO8LZoKqwYBUrDDPmcoVzQgxM3JqBv2LZqyRAHTR
         Dhmw==
X-Forwarded-Encrypted: i=1; AL+hErF8ak3xxn6w5Ta5AE+GKJBfkwNtLa0wV1bsQRMR4b1oEw1KEam8M8QJx268+IzEbMXdZXGqKKAKDIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6zaGPgxbrw8WMqjETn880cGc6XGrwjQxEPh3iVltlPRCqCTDw
	1mYKRRL1iJeo2xuSJrff4cRE6n9aInCj+AxGjkDM9OopDKAJYdatZ7Nqz8Zczxo0JOY6+B9G60H
	6HP3hV40RjJf+6xtP9DXzxhn5jT6zNYHouJfQGg==
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from jabhf4.prod.google.com ([2002:a05:6638:6d84:b0:626:8402:99b6])
 (user=rohithkollalsi job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1388:b0:581:b833:6c7f with SMTP id 5614622812f47-589a3972e49mr17191319b6e.55.1798440431464;
 Sun, 27 Dec 2026 22:47:11 -0800 (PST)
In-Reply-To: <20261225-u_ether-stale-suspend-v2-1-4704321614a5@gmail.com>
References: <20261225-u_ether-stale-suspend-v2-1-4704321614a5@gmail.com>
Message-ID: <18f5580b394de5f1.3137322e31392e36362e3634.fb605.0000sendgmr@google.com>
Date: Mon, 28 Dec 2026 06:47:11 +0000
Subject: Re: [PATCH v2] usb: gadget: u_ether: Clear stale is_suspend flag on connect
From: Rohith Kollalsi <rohithkollalsi@google.com>
To: Malcolm Macdonald <malcmacd@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Neill Kapron <nkapron@google.com>, 
	linux-usb@vger.kernel.org, Elson Roy Serrao <quic_eserrao@quicinc.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

I reproduced this in QEMU with dummy_hcd (high-speed) on usb-next
(190437dbf86e), using an ECM configfs gadget and cdc_ether on the host,
with KASAN enabled.

I followed the sequence from the commit message: unbind cdc_ether (data
interface back to alt 0), let the device runtime-suspend, toggle the
port's "disable" attribute, and let cdc_ether bind again. To check for
traffic, I pinged out of the gadget interface and compared the gadget
tx_packets and host rx_packets counters before and after that sequence.

Without the patch, traffic flowed before the sequence, but in all 3
runs the gadget sent nothing afterwards (0 packets).
With the patch, traffic still flowed after the sequence in all 3 runs.
There were no KASAN reports or warnings.

I only tested high-speed, so this doesn't cover the USB 3
function-suspend case raised in the Sashiko review.

Tested-by: Rohith Kollalsi <rohithkollalsi@google.com>
