Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798751198;
	b=yLdL0BWBYAZ33DXVjrAdQF0riW832ccdikPjxv0soR3/dlJKc0MhyFXUtY89JHbBIleS
	 4lJ2mmvVI4/KGFgRD2g6ombvgNlZDjByz+0oCsvi1TFVu02fNwJAR7d2t4jJERV9ROM3K
	 wFKnrAiE2GO+HaDpdvNLZ4eaKF0Mc5bjUZ/xPaUsLn+DzWk91uuOo2HsBzzjEr+kLDcGr
	 AA4njysxPv7FvLd1jstFsZVec3ND17ROX1GU7jY7oevLtPeULRFPm65eJa7K+GHJbU44W
	 I6Uss4GSDGSyjltR2v8qcv5zbOJvPDf1r6w+wv9DnxosJW/mXwbvUFpXBZhOCC9U2aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ak2kpSnxX/zGHmTVAdbWXhB6Ht13jzcdktR2lEXST7k=;
	b=btQSltOexvuM5FC5l8KnrJdzHyMSRHl1xM4Vr5bvxwfpEDwG3TTcabXamKAZsPj/eeEu
	 Yf5QEASYq+7UmISdkvlGE1TqXF84GrzBpqpuKQUiDhyxknX0OMlOdBAXl19iDDkTv5ihp
	 SiGxoaMJJPPD0Rnc5CUV/ut4YspMDUTQ+wwLuH/RYPBikDQc6yLzXCGUFDLsudcP3thUI
	 BF0CkQDpcsr4nPkijYQ2EYM1NJK4T8zuWRmZ/qEE403od699EX6aTEk7kZmnNNF4rSzwd
	 3p7qmsjMsjz1fvTIBD/n65VtCjhm5krdm57N2xGPNXHT0EkWEMJrSO4Y9l1tC9c6BhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=j-ernberg.se;
	spf=none smtp.mailfrom=j-ernberg.se;
	dkim=pass header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RbKCge44;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B076606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 21:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B076606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RbKCge44
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1d6231bbce7so5521885c88.0
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 13:06:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798751196; cv=none;
        d=google.com; s=arc-20260327;
        b=AJb3yxhC6+GL7lswAa+ApYmgfsQvA1I3YI6Wk58vjoRm5/pYpCxVS/TUkCo9l+J8tO
         symwG1a6u7bb7FiV6Dl0zwlSkMbMKyBYQYvm3adwnERNQAiewrz/H20XY4Fjtbmjnouk
         2FHZKydGieGNvsNOWzN3hUuubl+OSsSe9oqTP0CsU17NUt2CXd8UNKxx8txrx4zU0d/o
         isX+FEnkH/muEl6yXL4/SehI+bKBhAveTG0zwQ6z+t15dkhhudCplbg63u/e7blM3Ojb
         Ms0wMLPpaMstDWiw0fHxrR0f7QJ2wjJILcdvpkUymH3yZ75wtoFfOSfrAnMOybvJvRqF
         Zceg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ak2kpSnxX/zGHmTVAdbWXhB6Ht13jzcdktR2lEXST7k=;
        fh=1xVOMu+/LEN37dsRLYoGtb6ebBJZLs6rsOfyWXbJnlU=;
        b=ZT9xPbrUXJkNP9Vkm+poIfhYjivK50OEja8C1UxC6p0uWmPifyu4Chgqb+MYOYnPTX
         V0wA2bUovF+wJdbHWRhhS15uo+ZPwxn0rPNpY4kV8npvROhpIpldivJDmpldqZyvExHG
         cbD8ahuqGJdLzplcn0Bua/PBEmyupaw4wJ0ddfmySuwcKifoOF/m2a7+HNNltaKfOsJb
         z4TwLnU3PvgwHcREk1E7xwnhQMXR0t1xL91zu42/YVL7x/kP2ObsLGTto8oCh4L+xtVX
         15nReyQQJ5E2D/JezAATOtV4SNdlXYB9fNa6S9lmtoPKy28Prt5q0QE5C2D+j4CcFvX+
         MpnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1798751196; x=1799355996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ak2kpSnxX/zGHmTVAdbWXhB6Ht13jzcdktR2lEXST7k=;
        b=RbKCge44VPCEqNP8KqrNGAUaZ0NnmUy7xqZrjeacT+sQL7LNcGSPytocRazrL2rHEb
         vLP2vPuvLg/we7OdcYa1s+6dhjYh8+fakjrd4pGzsM8xo2Uq6wSjJnRPdGR/gqvDwmqg
         KB7SxaAsdOG/HEeYrW/IuIlzpjcXSkOBoSU0wqDtkJ0syFRFXFoOc70HjbgJfLxqbBGl
         DncsxkIanz4nwUTXrcdZ5qTye5aXBGCV8d+SmPw5JoaSgG3CivPxRBxCiypNfMr0bC1n
         xAYjmKdDkeghJgzG/94ZP/W4+KHchdivFdzyMk1Z6uzGUzo0UYgy4BbhX+PQ6yfHUvpF
         WslQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751196; x=1799355996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak2kpSnxX/zGHmTVAdbWXhB6Ht13jzcdktR2lEXST7k=;
        b=Risgqc9eSbqVp/hyYm7WX9SCkswgAwYIIiSlVZa3RIoVbRQNinhDYIz70MPGfvvtSk
         jpEHojiHqBete3oBwn3WbKARbUkt8GtmuJjcYtA+CEz8/qWCg/CsqbQmpIOPlVEnC9x1
         8U48j74AnI3R+4hFi/xI+UoZDPE+md7ImALt4PHjrSanFe9755C9CTYJCP26iC4k6YHf
         WOfs1Bqkbu1cth8IFx67sGdcVaTLXxwHrOONeu4NG6fZsp2pYA9HB+C/FEHrQHpNeRZp
         WdlITgq3eeNyXGRFG9bBU8YPdsfbNxfQez9yOG2tYbXSD4RY0jY/ThlgjvOVQ0L2uibO
         2/2A==
X-Forwarded-Encrypted: i=1; AL+hErG5zY6uqK5/51B/sr2bdEAe+5mHtRYJcZdqdyALVCoDuqCvpJuaj/9AS5/TUue19vw0UAOnqY4CKXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkTJfEJRh4MthPrIdUYEHEEJGzz9TmAJ8bg/9Rd1xTfVZo1lmM
	acWegQJqNrvyAHITvoDanmscCEkO7ikO9jSybeuZGYuW9bo+EbpmQUMkm/hfoQRQYHMKrbEzjdx
	NaC67M9WIpq+3OfaOt//XWsotssMw84kbfmR2BXiIuA==
X-Gm-Gg: AZFdTZeoPVsXswmJBf7vk3tYwAcrMsAqC5HFPSaPqlEFb/CwcbbYjG9kA5rtxSAZnUV
	dRzXNzM0en2Y/zoeBcpsm+VFVYZOK57AV3dU4hq913LnC4ei4PdWk+Z1yeFRnKbQFjDXUxHYmyQ
	6fqzj5WBpRFCnTFzdSnh9XNX03TSj+ng4O1732lt4luDgtL4sdgxcm4Ed5t75oncXidRx7Cwn/z
	G1H2qKVgXwf6qt7sTVSIcbbUP8PoY3SGrVSoXSG36o30qYg53feY3p6CQvPgnoAsI+DoKYtsslB
	3MVBtM00cEA+3GforjU9277dJ+imlAQiBr3TLHRbF2EMlFfFBMdZ+dJvsa8kp84bvBH0v0oE9qy
	aXPqCeySt2QhxY56PHRkfVf1ljpFFc6bUSxk3wDQbYwlDEqWRAjNSwQ8l1n44oxb3xvweJKQZYD
	QlNJ2z/8SmOvHta+b5dgNNLeqAv72OEtwtZj2RJKibVJZsvWw6qWpMfrA4rAoImB6NjeIllxCLF
	exTh1+Vgg==
X-Received: by 2002:a05:701a:cc81:20b0:1b6:1ed4:a11 with SMTP id
 a92af1059eb24-1c9b94db820mr28465278c88.28.1798751196235; Thu, 31 Dec 2026
 13:06:36 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212209.3537871-1-j@j-ernberg.se> <563da14e-6409-4d8c-8b54-4eacbe762b65@linuxfoundation.org>
 <e0f70952-596b-4317-b31e-94f0055eb441@actia.se>
In-Reply-To: <e0f70952-596b-4317-b31e-94f0055eb441@actia.se>
From: John Ernberg <j@j-ernberg.se>
Date: Thu, 31 Dec 2026 22:06:25 +0100
X-Gm-Features: Aa3M54pGoyKOFpzxhkrnQ5TiPUFTgL4kH-jBDfUrsGPsldCzD_1-tKaTd1EHirU
Message-ID: <CAAHg4Zi+TNLa-YZE3tna2sUhu59HYgW6v9sNfTWZk_WLcFbCDg@mail.gmail.com>
Subject: Re: [PATCH v3] usbip: Stop tracking work context in event_handler()
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Hongren Zheng <i@zenithal.me>, John Ernberg <john.ernberg@actia.se>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Nobuo Iwata <nobuo.iwata@fujixerox.co.jp>, 
	linux-usb@vger.kernel.org, stable@vger.kernel.org, 
	Wiliam Puranen <wiliam.puranen@actia.se>, Michael Grzeschik <grzeschik@puzzle.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shuah,

On Wed, Dec 9, 2026 at 10:57=E2=80=AFAM John Ernberg <john.ernberg@actia.se=
> wrote:
>
> Hi Shuah,
>
> On 08/12/2026 22:38, Shuah Khan wrote:
> > On 12/8/26 14:22, John Ernberg wrote:
> >> From: John Ernberg <john.ernberg@actia.se>
> >>
> >> From: Wiliam Puranen <wiliam.puranen@actia.se>
> >>
> >> The work queue used by usbip is not pinned to a specific context.
> >>
> >> When usbip_in_eh() evaluates if the call comes from the event handler
> >> it doesn't actually check if the call comes from the event handler but
> >> if the call comes from the same context as the event handler was first
> >> called from.
> >>
> >> This can result in "sticky" devices on the client side, due to the
> >> teardown path in stub_disconnect() being lied to, and thus skipping
> >> the teardown when it shouldn't, or vice versa.
> >>
> >> Fixes: bb7871ad99ea ("usbip: event handler as one thread")
> >> Cc: stable@vger.kernel.org # v4.6+
> >> Signed-off-by: Wiliam Puranen <wiliam.puranen@actia.se>
> >> Signed-off-by: John Ernberg <john.ernberg@actia.se>
> >> Signed-off-by: John Ernberg <j@j-ernberg.se>
> >> Reviewed-by: Michael Grzeschik <grzeschik@puzzle.ch>
> >>
> >> ---
> >>
> >> Fixes an issue we've seen in our CI where USB devices remain in the
> >> client
> >> after the server side has been suspended, even after the USB device
> >> having
> >> been removed from the server.
> >>
> >> AI was used to help us track down the issue and fix drafting. All
> >> testing,
> >> verification, and final patch was done by humans.
> >
> > Did you test for regressions if any in a normal use-cases or was the
> > testing
> > specific to the issue when the server side was suspended?
> >
>
> I asked Wiliam who did most of the work on this patch (he can't send
> plain-text e-mail yet).
>
> We've extensively tested the device removal path before and after fix
> and have not noticed any negative side-effects from this patch.
>
> We've also not seen any negative side-effects in normal runtime in our
> systems since we introduced this patch internally in June/July.
>
> Best regards // John Ernberg
>

Just checking that my earlier reply made it to your inbox.

Best regards // John Ernberg
