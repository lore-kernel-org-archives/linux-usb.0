Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389884;
	b=jZuSW0hsUc2HZihW6R9cYHnxReGOBG/H39mvlArHkrPfL9kNJ2wbLRw+EUKcCaEhMEsr
	 /fJ1IwEuhxL9jNL3lTR/1+jLwcuQKbU0dCyzNHsKG52rNOupzq9tUP4rL0jbKm28dz4+j
	 1qeg3vG8aXOai+b6ev0ap6+lpTOSQjay/w70/9u9ZimG5OZOGIB9tlz/T4vF7PZ6OPFyL
	 6VnX5kjJJzu8Vl3WwcjDaKzr8s+rXd5i4QoJea/TxaqpU0vt7XuU0pJ8sq5fWYv6m3oLb
	 iVQ0/l3H3R2rECpfA/Q4eiaxP7kBz8v8q4OdIjl/mg8JclAtvUZXkjrwwsM4ObuHXBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=csuBosse/ijNMygO3gb1ENktTIpG2qbzF/DDO8z/Zuw=;
	b=im5ZqzL5oO/1vSCsbzxP+DxDGtLZy7j+mQAyOJT3U05Ysqu2mNgYraMQ4QGfF7zH6wlM
	 GmQAZhRMjGX6MscAHxl46nWEA2WEzn/rNoXZ3MAMnZ/8TrON9INOlJdOhZRVgFNBMKtXn
	 AVAyYEFq7drnJ5RCbkK8bVWyJrah71gkZZzeNOAJQ3srvvELUZdbft7e61r0Xejopbboc
	 Et4KPnnh6tRXcp0zDwW65oIeVB1vfE3OQ1ZHP1sl4CE5s9TTFyHKikd5jl9PVbRpZZEs3
	 eW1uyjBr1N4cNbjOAR9Xr5yvSHm0HS593STuwkDRaAjrkKplUTa206jGfn/7JrUX/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=J4URON0O;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9722606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 02:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9722606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=J4URON0O
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-923f3cc84f5so11014976d6.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797389883; x=1797994683; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=csuBosse/ijNMygO3gb1ENktTIpG2qbzF/DDO8z/Zuw=;
        b=J4URON0OM4CRcPhKZGIW75tQSqT/lpB1WEkXDiavBpFcr8h6qfpFZlfi9AviK76wgX
         TfhH4NwR7V1GIAhO5SdGy6vH6WrJS2adixYIisS3QUGLXAZlDVgNFhNyf/zkGYVr5MwX
         WTTXBTIRo2TI3QcNV774udDpvvNvDmr5uTIND5OgMv/ODyNwXVXvgNAI7HSehgMk3wzY
         zfcHJH81c8bn7OKiSZoHjYRoGQe0dN74/tYuagWssWIo7kRNymluZ1NtgdO2Qaqan6UB
         E/MyqzBO+CflOXeXZxI6HnLvd8//S5YUPIzj1yZPU8FJQrxv12CcsCWASt+5biTrFY0h
         8b4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797389883; x=1797994683;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=csuBosse/ijNMygO3gb1ENktTIpG2qbzF/DDO8z/Zuw=;
        b=nKKeMXit/p4MalIRojUVP662Cp9RL98olGqHUI1GgWfOZPE0p77Wxe+j7nTMMw8SdI
         3b4tKt8K7/d9/Se/1EZlJ7lq6Ben621373dd+mxjZM5xfIFFZguwTIpiFaOt6xUDv2Wa
         1tpRkK0MqG0hQ3hXzijSwIJM3sGCPrTGkYwdWVi3sENxDCSQif5BXt79WMdGYG5CaMu3
         lhGCgJAzAaex4xwpWvEhJx0NSbHCU8rm6XZq5cYhD1wvzOgEI2d5W99T5x3Ck72FER4H
         mX9YfLAx6oc0HRVxPsvc+W9WTaBz0sQ63jK2bvFiQgf6YtETm6sLaIx9jefSXyTAlG5Y
         Hmqg==
X-Forwarded-Encrypted: i=1; AL+hErELKJK6hIiou7WS54Bgh/orQKi3QDuICPRwbdFX5O56VFrZ9tmtsiNXVZbEVzwlepozQYqA5461maQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqYBxoQnrPiLWe7PrnAlUElhK+Xp6HLABXOFNKnj2H+2qVZJAh
	gjwiQgv+4Xs7edgEYAyrW56gCPnSELKavao+WgmAtrRQctOyjbb0592vsbb6dssepNSXwgY6pCY
	89GNr2w==
X-Gm-Gg: AZFdTZeZNx4++ZtWpjCnB07oZF+WS3zwWxzX9+f1Oqrqranasbv6XW3Di1WK+6s5Xp5
	4aXkjg8sWFsTTb9JsBuPX8sTXwDP0KgPzhc1r5NyONy4gRQLKyMCk1vR+KKVJ/kwbedKU89yE9k
	WIqW/g4VSQ8OROELAyoYni+nAfTnc36igTNL6jOZCx2eXcjojEve3RRgRMJTBmqRbtWwnATIXOX
	/3Ynx4Fwnq9hraS0KfKiVKLMQ//Er4eXYs4dtQhMTGyKx1r5AMCcOc6vlQzO+XbHZ3LOOI/p1VA
	6SIxcGT209W/F5ptGtQuPLJMpljRlhSafb32uUiKe4lDD4QtYpvAh/5pzOn0yZdFdV6x7aCki26
	7EsNGnaNsbmhF5ozl2oOutBGdf2fRzqWqxKsy2PZvB6JZdsNthlINy1N/CH97uG3O5RHUw7Ls1S
	0dRx+iCD4dkUAhRBowIxqo3XZ6cbhF1OgFtZvxXBisXJqpcsEQD5mM4TfFFt47gWKar1eRbFdHt
	BFD0jyu2gpoHHO760nNeJ3F9YY//+U20pF6IvkAwWIKvwvJjBxTeHUSvsY88X/8B6lQCvF3nGWF
	94n7w8+QeQJXmHCNJqWFD35p4WT8lcfe9XPqlNdzkMuttS7/5ZY=
X-Received: by 2002:a05:6214:6288:10b0:924:1dd8:adde with SMTP id 6a1803df08f44-92436267c03mr16239336d6.0.1797389882605;
        Tue, 15 Dec 2026 18:58:02 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa986sm9055176d6.18.2026.12.15.18.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:58:02 -0800 (PST)
Date: Tue, 15 Dec 2026 21:58:00 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: hub: power cycle SuperSpeed ports that a warm reset
 fails to recover
Message-ID: <22432e12-ca81-48c9-a6bd-050b4b4f4e61@rowland.harvard.edu>
References: <20261216-usb-hub-ss-inactive-recovery-v1-1-f6bb032c1338@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-usb-hub-ss-inactive-recovery-v1-1-f6bb032c1338@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 02:47:20AM +0200, Dmitry Baryshkov wrote:
> When an onboard SuperSpeed device leaves reset while its hub port is
> powering up, the port can end up in SS.Inactive. The hub driver then
> issues a warm reset, but on some hubs (seen with the TI TUSB8040A and an
> ASIX AX88179 behind it, after the onboard device driver released the
> AX88179 reset during hub enumeration) the warm reset never completes.
> The hub driver gives up with "Cannot enable" and disables the port, so
> the device stays unusable until the port is power cycled from
> userspace.
> 
> If the warm reset of a port in SS.Inactive fails and the hub supports
> per-port power switching, cycle the port power before giving up. This
> takes the link through SS.Disabled back to RxDetect, after which the
> device is detected and enumerated normally. Do it only once until the
> port is reset successfully, so that a broken device does not keep the
> port cycling.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

> @@ -5772,6 +5774,32 @@ static void port_over_current_notify(struct usb_port *port_dev)
>  	kfree(port_dev_path);
>  }
>  
> +/*
> + * Cycling the port power takes the link through SS.Disabled back to RxDetect,
> + * recovering ports that a warm reset fails to bring out of SS.Inactive. Do it
> + * once until the port resets successfully, not to keep cycling a broken device.
> + */

You might want to rewrite the second sentence of that comment; it 
doesn't make sense as it is.  Something more like this:

 * Do it only once, to avoid an endless loop if a broken device is connected.

Alan Stern
