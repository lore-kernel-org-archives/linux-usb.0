Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022406;
	b=eORHRaxt4ktXB1SI3IIHj8YGtEjOA9wPA1OVIIyX9jfzaJdU7/ToNXGtoTuAvqhX+7NP
	 YZcUV2bHes/FN7Ug8Crezn9EgASvOTgpJ3NYZR9O7BQt29pu59Xo3981x5JrdF3cTuKae
	 lte0muFq7sWxQeePZmnYYt+SsDruTc4QDnVN9RMTqsLMjEyie1qFKMZ4ohwiDlEm3ZD8d
	 zAgfv9sR+WipjbB4Q1ON0htyHStV+2rHhGnNLcU1R/yLjMEE+ATQs5F/TYz6UCMffeKB/
	 YWmCaYRbgGmVo1yvBKq27AvGgstmGDUtdGkKaNtUMzJVdAjbmSBpz3II89Pl9w6bszQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022406;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bNx6VM6WnJKk+/PjBt4iSlGjeKaUohcXSIWrs+OONOs=;
	b=WTOT3DFGkoxeE0QG5I4U4YYFchFZvl9Lw2hiX3BjuNmEYlYYXnIPEKFHqLyFhQESD1pr
	 LmTRFmORExwxoESc6R/3pwnAwNt8PWUGnhsAVNWmbZoo7gUl253NqvkNoCS/PiOoHeQWv
	 KiUXEeU0xXwBXLS/i3pU10y3PjNahIsgShC4OQsT4tMVQAidTqOcPf3wYQtfrQsx5aFCN
	 RbgWfbkTZixRIZXg3c5zeC3i+Se7FsEO4U3EOyc8O177oQvU510uO5BtlGdXVLlo5iHEy
	 mUL8A7wzxXRZHYPMmoiBquyLjskwSXZXMx7FyGo+hP+R5InNJ/+ynfcRYuFdKgprhwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=X7w3yKYL;
	arc=none smtp.remote-ip=79.135.106.98
Received: from mail-10698.protonmail.ch (mail-10698.protonmail.ch [79.135.106.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C58606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 20:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=X7w3yKYL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797022403; x=1797281603;
	bh=bNx6VM6WnJKk+/PjBt4iSlGjeKaUohcXSIWrs+OONOs=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=X7w3yKYL/LNr4nUEy5j/BEHcYY3OBakvicnlGRq0kZn9Vqjq8xSjItRef0sHishs8
	 qL83O/BEGW+7+NK55XM5DIHm/kbCkSiLvlDiRDQKZ/NXbUDy3sj884ghrlUJ3x17zN
	 gDmJIQ+EjhHKBY5DLdl/KSmoMyRidRARSF0xZgV3SOpJHhyRc+l4rQDM/IsQDjH9o5
	 SDtAv5LgD5Ig6+72wYpkHOqriH/4fmIo866hlmX6Z7llEPRUiE2eYP/1uJP6c/yOYy
	 C4vDvyfQCxIY5SZRK8+U8LSC7870y9PhXNOmV6Hsngtvy2/EwSlxatkSzGsCrDa3md
	 5sPOKyw7vo/0g==
Date: Fri, 11 Dec 2026 20:43:13 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Cheng Yongkang <teel4res@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 0/4] usbip: fix residual wire length, ISO and flag checks
Message-ID: <179702178325.2144882.12541772547559263173@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: e213e0f4de3299c1868f1789a870ec909fb49263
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

These four patches close residual peer-input validation gaps across
usbip_common, vhci_rx and stub_rx when the USB/IP client and server sit
in different trust domains (for example, forwarding USB devices between
virtual machines):

1. usbip_recv_xbuff() narrows u32 actual_length to signed int before
   bounds checking and skips actual_length checks on OUT completions,
   letting a negative wire actual_length complete an IN URB with status
   0 and actual_length >=3D 2 GiB.
2. After commits 1897852293fa, 591c1d972d8f and 74a2287209a8,
   usbip_recv_iso() can still wrap u32 total_length modulo 2^32 on
   multi-megabyte ISO URBs and leaves server-side CMD_SUBMIT ISO offsets
   unchecked, while usbip_pad_iso() returns void without failing the URB
   and corrupts outgoing buffers on partial ISO OUT completions.
3. usbip_pack_cmd_submit() and masking_bogus_flags() allow
   URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER from the wire even though
   the receiver allocates and maps its own buffer.
4. stub_recv_cmd_submit() casts signed wire transfer_buffer_length to
   unsigned long long and accepts USBIP_URB_DMA_MAP_SG on control and
   isochronous endpoints.

Tested by compiling drivers/usb/usbip/ with W=3D1 -Werror on mainline
(b3b75d4f18c4, x86_64) before and after each patch, and with userspace
ASan/UBSan test harnesses driving the extracted usbip functions with
crafted wire PDUs. Not tested on a booted mainline kernel with live USB
hardware.

I cannot add a Signed-off-by line: I contribute anonymously, and the
kernel requires a known identity. If these fixes look right to you,
please take them over under your own name.

The patches, commit messages, cover letter and test harnesses were
prepared with an AI coding assistant.

faycalbaklouti (4):
  usbip: check unsigned actual_length bounds in usbip_recv_xbuff()
  usbip: tighten ISO descriptor checks and pad_iso error handling
  usbip: strip URB_NO_TRANSFER_DMA_MAP and URB_FREE_BUFFER on receive
  usbip: stub_rx: reject negative lengths and SG on control or ISO pipes

 drivers/usb/usbip/stub_rx.c      |  28 +++-
 drivers/usb/usbip/usbip_common.c | 211 +++++++++++++++++++------------
 drivers/usb/usbip/vhci_rx.c      |   1 +
 3 files changed, 153 insertions(+), 87 deletions(-)


base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
--=20
2.43.0


