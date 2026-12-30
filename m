Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636679;
	b=uJLUg8nC6WEGn/Gx1iGP2JG2YUZrUikPPetyNeg624AlH32qSFDwP7vAE3Uphui0uVjs
	 g+401rA0OYGaf79jSxlbaXs4c8Zd3NfgbENaafCVG7JK0/IPhNzRsLN81uJ+JhkI/xbdm
	 U3RfszJkEpLSUADLHdcpa+Nf6EWvk9rXNmrFWSIqv5JoECFy0BjoVtilqneFgWK+dLBD7
	 J1oByuoWMMbArXHO87QEPAN5NHuqBOylbZv6tRjftsmvEfBbMoRpU78PEbG9PMwXvTlFs
	 MFlPQcC+2RrEQ/nu8Ng8/lsBMQ7w+5N6fjKZdV4AI15TghLYSkTRsW21/bYeQcLajMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636679;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6OGoZ+zl3I+kzMSuB577smF7GXzBpt7moa1zzWwWKt8=;
	b=KOR9+DIU1/WNVCtVcNLGk4oaLIrCkO2kUaq+oYYiSnzYYphzfC2ADUXxcGWfeFEDbcoL
	 uswlRMn+w+sRWr8HVt9gfgCKCLCpQ35U4nXxaziXTI3Rs0Ld8S+PU3LYwZ5UO049wWFtJ
	 7oEivUQnAfzjFzgoQSzyuLc5sP+YuarvgO/wJ5YKlRuAhL86l3PP92e/Tw/p3LcrKHQbD
	 whYc0K6bFgrgF+iy1UcqcRoPhJaeQFMGum8MIXwiu3AhGA0VF2r0kePK65W9zKE2LpfmN
	 YW6Wbr9z4Sj+yILPPgoJ6ptwZPbwFR6XKGLJVa44l7PCZZbApVt/bf/WfPUGMZ4xzmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IUqOA3Qd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1F6606A31F;
	Wed, 30 Dec 2026 13:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IUqOA3Qd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27C31F000D9;
	Wed, 30 Dec 2026 13:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798636679;
	bh=6OGoZ+zl3I+kzMSuB577smF7GXzBpt7moa1zzWwWKt8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IUqOA3Qd4gw4EqRrDw0psw8s/2WGLsG3WRixsjCnRHgbQu8rtG4mqfEVLBDae+Qle
	 wfIWMZCMmOqT4o1Pnlvy8DIcwKyzjInWgAKhJnwZUuXsMw6XGNOxOutcOJwzvnD2OB
	 +Cg4swcknn8OaCNP5NeobvOYaS9nZoERZZjz+LaA=
Date: Wed, 30 Dec 2026 10:39:34 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Oliver Neukum <oneukum@suse.com>
Cc: Alan Almeida <alan241093@gmail.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] USB: cdc-acm: send ZLP to Uno R3 clones with a fake
 16U2
Message-ID: <2026123026-overstate-maximize-341c@gregkh>
References: <20261229170442.621087-1-alan241093@gmail.com>
 <5ff69386-78bc-4072-8ef4-abacf05d3735@suse.com>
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
In-Reply-To: <5ff69386-78bc-4072-8ef4-abacf05d3735@suse.com>

On Wed, Dec 30, 2026 at 10:20:48AM +0100, Oliver Neukum wrote:
> 
> 
> On 29.12.26 18:04, Alan Almeida wrote:
> > Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
> > is a different part with its own firmware. It uses the VID and PID of the
> > genuine board (2341:0043).
> > 
> > Its firmware passes data from the host on only after a short packet or
> > after 1024 bytes. A write whose length is a multiple of 64 bytes gets
> > stuck until a shorter one follows.
> > 
> > Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
> > packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
> > genuine firmware.
> > 
> > This does not help with another bug of the chip: it stops accepting data
> > when a single write is longer than 1024 bytes by a full packet or more.
> > 
> > Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
> > writes to the Uno bootloader get 32 of 32 replies in three runs, and none
> > without this change until a shorter write follows.
> > 
> > Link: https://github.com/iwtga/uno-r3-fake-16u2
> > Assisted-by: Claude:claude-opus-5-6
> > Signed-off-by: Alan Almeida <alan241093@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
> 

Something went wrong here again :(
