Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715981;
	b=J4NVxGplrYj5dKAeIHtXpm3/5oX6hxxz/wLA70YoOFSRhMh664Rp9gTWAzYfh1C6c1cH
	 s5bBY4H2SFJHfxINq0s9Gsy5nj29ejcwOxCYHY6bkiaEMhj4b+AdJDJflLqi0OJMCA91C
	 gFMtqRl8KH8AUOBd35NkZ3TChRzJdpbgAO/7wyteOIHrgByesS2e5Gn3SP2q7fomTZfuf
	 ZaBrkO+Z7hsMs46YTT93JA+6YZWi2uAjwlxO454RNXGFN/rN1/IpdTTIzt9Vyr36eueRQ
	 5LPnuHD3S754MehdJjocxvGha60BSyQ+vbK1oubmuXxr4XpjjqsXLvb2PKiEay+1cNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715981;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HQzqzltqahD9e5WGmb/mnBQemSGaPGtOjMT5odckjbg=;
	b=ynfM3Rw2eOKonMyFPiD2ytHqSyz4v7ENyIV0DULOf9MtVneWBSOPhFLJ7KIEObO89Hbl
	 3aCgyUKdhUeO8SKJfrqR13aTBpuNk45eYElgCeEwWqDpIazkJ3aNNlc1gMRaovB3unkQD
	 IP0sV1o3qO4QzhyRdxRdIWRgeD4Kx4MGzlYin5NsBZkjJSquOVUOSRfkVsjFTN2nQPInv
	 6qsBuFa3OmNeYv4UBHzjJQMDTmpSjMSWO1gQw+meq6LaUkzf1VPBssjJgZtgLasyfkKhK
	 zklHgEvA5TTV+g4AMq9CAJx/rdN6UdlvNnkWHEeOwdU0ozAB4K6eUMoGk1Wh6TVyfng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPIpXsZk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F004B606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 07:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPIpXsZk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930801F0092B;
	Tue,  8 Dec 2026 07:46:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796715980;
	bh=HQzqzltqahD9e5WGmb/mnBQemSGaPGtOjMT5odckjbg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NPIpXsZk4eNR+lb9v+ljUj3tdB3kfgCdocLGk0lRcn5IuLGWmnqBpIPNyw1My7Iqo
	 +wYKfvTbDnEcZlYxkz1hYLAzZJ9kZ9GMWi+0e1iGUOH2hU8Zh695FOXWFa99R4fMHU
	 oNqkGGdtDs+US9yFqC61eMacKf8Irt8mrSuGqb8awQgNt62EI4rkUSARrn9epAZu7r
	 00NFvD1M1QoY8AbareP9DCvYHnthyGP4IvLVqHMUGFGFQYhe9Uea0o6NUpUHLo7Ipv
	 L+d0RwVecUS4dwklKtd4/U3JCLVshmYbDdE873HB6uOTdrAl7bMcrKARfOa7mx0jrd
	 mnybOZfN/rPVQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xapty-00000007bex-1tQv;
	Tue, 08 Dec 2026 08:46:18 +0100
Date: Tue, 8 Dec 2026 08:46:18 +0100
From: Johan Hovold <johan@kernel.org>
To: Maurice Walker <maurice@walker.earth>
Cc: linux-usb <linux-usb@vger.kernel.org>
Subject: Re: [PATCH 1/2] usb: serial: option: TCL IK41 / IK42 (MBIM), only
 bind serial ports
Message-ID: <axe1yjkgXotHyzd1@hovoldconsulting.com>
References: <238992317.18518625.1796691953977.JavaMail.zimbra@walker.earth>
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
In-Reply-To: <238992317.18518625.1796691953977.JavaMail.zimbra@walker.earth>

On Tue, Dec 08, 2026 at 01:06:23AM +0000, Maurice Walker wrote:
> TCL (Alcatel) IK41 / IK42 series devices in MBIM mode have 5 interfaces:
> 0, 1, 2 are the serial ports, 3 + 4 are MBIM control + data.
> The option driver only reserves interface 3 (MBIM control).
> If the cdc_mbim driver gets loaded too late during boot, the option driver
> claims the MBIM data interface and cdc_mbim fails to bind.
> Fix: Instead of reserving interface 3, explicitly bind class 0xff only.

> diff --git a/drivers/usb/serial/option.c b/drivers/usb/serial/option.c
> index 65506f6e1502..052709577feb 100644
> --- a/drivers/usb/serial/option.c
> +++ b/drivers/usb/serial/option.c
> @@ -390,6 +390,7 @@ static void option_instat_callback(struct urb *urb);
>  #define ALCATEL_VENDOR_ID                      0x1bbb
>  #define ALCATEL_PRODUCT_X060S_X200             0x0000
>  #define ALCATEL_PRODUCT_X220_X500D             0x0017
> +#define ALCATEL_PRODUCT_IK41_IK42_MBIM         0x00b6
>  #define ALCATEL_PRODUCT_L100V                  0x011e
>  #define ALCATEL_PRODUCT_L800MA                 0x0203
>  
> @@ -2189,8 +2190,7 @@ static const struct usb_device_id option_ids[] = {
>           .driver_info = RSVD(6) },
>         { USB_DEVICE(ALCATEL_VENDOR_ID, 0x0052),
>           .driver_info = RSVD(6) },
> -       { USB_DEVICE(ALCATEL_VENDOR_ID, 0x00b6),
> -         .driver_info = RSVD(3) },
> +       { USB_DEVICE_INTERFACE_CLASS(ALCATEL_VENDOR_ID, ALCATEL_PRODUCT_IK41_IK42_MBIM, 0xff) },
>         { USB_DEVICE(ALCATEL_VENDOR_ID, 0x00b7),
>           .driver_info = RSVD(5) },
>         { USB_DEVICE(ALCATEL_VENDOR_ID, ALCATEL_PRODUCT_L100V),

These patches are corrupt (tabs replaced with spaces) and does not apply.

Try sending to yourself first (e.g. using git-send-email) and make sure
you can apply the result using git-am, and then resend.

Johan
