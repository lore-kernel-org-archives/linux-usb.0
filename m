Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272705;
	b=g4zDcGcT6kIa9pXMHPzY+iGaqR5o/3ofF1RjNk0FmqQ0iwq/FEkJoJmDI5osNRvSVm1P
	 +yE/SF/6KQandi+jJc+ug+EjJFxFpSKO0qRdcIyUrBBc4t3fnoiBK/v08laoHkpkdQeIj
	 ItvEPl4bkc6CtHAnyXZNLCIZyVy5m+3nt+TwG55/QLIoQEoJqVccTdZKf8gkIVnAREynM
	 ltVVvoGLSA1ZeeW+7NHNFlfUMbuXiY3uQ851HkdQaB7n/KvIHoFJ3a22/LRK6PWWIB+XO
	 qSlibq2gkfiQQl2VZ8U0cMeAJ7IPygPtHGkunmzPQUXynkxkGq9SAbN2pvtQGYaw45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272705;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vVZ+e26oxf8CZPVyLdHLGwT/37Q4/We5yFtDQw0fOJw=;
	b=RYyNk2QQDfDc3en7JrK5DgTErkiTYlawoX5AVzLLkgCexbVnkhdf6bWTN3SIjRbOV44z
	 J7o0HkiUHh7A8SFGL2rH7LwiH26BMyky5WxX0yhyJ5WEZpWPG8DPfxfEJdCLLSVddlpxQ
	 kMoTwm6hUai/dBdfaXbC+q670jSClZhKuS8E/nXzOXOTizGrimc2Ps6Nz0uGcKORIH2Og
	 ZBUdCSvSaHrNGURZ9HhBhSbjg0trvnz1fc4s7d2GzYxl0NHOg6yVkEJYYEHbQ8rNE8+oP
	 mhV78MvkiXpkpsK9bvUfGGC5ok1dRGTTs2i0QAbAe0tbJyJkk3BO8gvVrMnP3JD9OOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ac6xmxxsjbfdbfur7na5iczb7i.protonmail2 header.b=L8odSKlj;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F092606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 18:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F092606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ac6xmxxsjbfdbfur7na5iczb7i.protonmail2 header.b=L8odSKlj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=ac6xmxxsjbfdbfur7na5iczb7i.protonmail2; t=1797272701;
	x=1797531901; bh=vVZ+e26oxf8CZPVyLdHLGwT/37Q4/We5yFtDQw0fOJw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=L8odSKlj6kmIu8Qb8HWNwtDlXaFdJZ8hxcCYIJTF9MyP1OjHol3Q0rPumFVFehgBS
	 UO9LYQU9FpgVLkYLmKzDi+dA+g90wG6hozz/ZUt+4GzsZ1m8IheCbslW8BmhkSdXoZ
	 DLd+UnVoQFjt/f6OGHn+KRA9xoRKCizOSek1AH4+m19G1SdNs6mj3cBApgllhwfcG6
	 SojE3yPfJGNCcEgSC2rswBZD3cQEMFJ63TneUuREVdLW3s0AAjJXUOpAlm8ze7x85I
	 6FxvNo8Lf3kSETl9zqIm+IR7o5TNy4KF+g0aJP9kKJDHuy+Vq2j4BVnJ3hBJTemhr0
	 iORyR9ZMGy0fQ==
Date: Mon, 14 Dec 2026 18:24:59 +0000
To: Yongjin Lee <contact@marulee.dev>, Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, Sebastian Alba Vives <sebasjosue84@gmail.com>
Subject: Re: [PATCH v3] usbip: vhci: validate ISO responses before updating URB frames
Message-ID: <179727269215.1770485.9557582006430474040@proton.me>
In-Reply-To: <7ccbd919dc5e0d24a80668d021598fe6ba091c56.1797253098.git.contact@marulee.dev>
References: <20261213195808.1844-1-contact@marulee.dev> <7ccbd919dc5e0d24a80668d021598fe6ba091c56.1797253098.git.contact@marulee.dev>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 78fbc41fb4910ba5e83ad656cce143fd73ee9cf0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Your report on my RFC v2 2/4 was right. In a QEMU test, that patch
failed the unpadded scatterlist (SG) ISO IN request you described,
which mainline completed. I withdraw 2/4 and recommend your patch for
the VHCI side.

Your notes say the UVC tests were not repeated on v3. The runs below
compare mainline 09a36f3815fa with the same tree plus v3. They use
uvcvideo and snd-usb-audio as the ISO consumers, and a test driver
submits the SG request from your report. Each case ran three times per
kernel in a QEMU (TCG) guest with KASAN, against a scripted USB/IP
server. Each result held in all three runs unless its entry gives a
count.

The server sent five malformed ISO IN replies:

1. UVC, frame 0 at offset 4097 of a 1024-byte buffer
   mainline: uvcvideo got a pointer at buffer + 4097, and KASAN
             reported out-of-bounds reads in 1 of 3 runs
   v3:       URB and both frames -EPROTO, each frame's actual_length
             0, and uvcvideo did not get that pointer
2. UVC, frame 1 at offset 4097 of a 1024-byte buffer
   mainline: the kernel logged "pad_iso: bad dst", uvcvideo got a
             pointer at buffer + 4097, and KASAN reported nothing
   v3:       as in case 1
3. UAC1 capture, 4-byte frame at offset 100 of a 100-byte buffer
   mainline: KASAN reported an out-of-bounds read in
             retire_capture_urb() in all 3 runs
   v3:       URB and frame -EPROTO, the frame's actual_length 0
4. SG ISO IN, frame at offset 4097 of a 64-byte buffer
   mainline: status 0 and 64 bytes, with frame offset 4097 passed to
             the test driver
   v3:       URB and frame -EPROTO, the frame's actual_length 0, and
             the submitted offset 0 kept
5. UVC, reply with 1 of the 2 submitted packets
   mainline: status 0 with 1 packet, and uvcvideo resubmitted the
             URB with 1 packet
   v3:       URB -EPROTO with error_count 2, both frames -EPROTO,
             each frame's actual_length 0

With v3, KASAN reported nothing in any run. In cases 1, 2 and 5 the
runs also checked recovery. There, vhci_hcd dropped the connection
after the rejected reply, and a newly attached device then streamed 5
of 5 video frames. The SG request from your report completed with
status 0 and 64 bytes on both kernels. Normal UVC streaming and UAC1
capture worked as on mainline.

All runs used ISO IN in QEMU. Not tested: ISO OUT, SG replies that
need relocation, real USB hardware.

The logs and the test harness are available to maintainers on request.

Written with AI assistance (tests by Claude Opus 5.5, text by Claude Fable =
5.2, review by GPT 6.3 Astra, Gemini 4 Neon and Claude Opus 5.5).

