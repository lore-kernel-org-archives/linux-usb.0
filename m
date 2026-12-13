Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187522;
	b=Y7uBi+cR0sYP+6q2b9yZE6AVOPXxj8sVJ7AVMzf/aFlD8PrVM6JIKWftjbuamZJeE06V
	 eLCwNB7ZWsXK6UPTVdn/xcF8gV//dCy/EzOFZHYUdDtJ1RchIfmsFQ1CpNW4+UVe3w7l7
	 EImJtg0+EUncG0sQMLFpzGL9ih7a7N9E8cKiTxur79tYrfTLNm7hxmjQDzLwV74kyvh2i
	 R8XBRBNK9XQUIZU98tRCoG/kj1OJPmgZk3IFlBX5TiRaJQRXXsKmaLtjel3KwgZPEZaCv
	 Eo40y9inYgruSc3QqOC4ZkWcjJeltfxN1UBTzxjTQvnTBC521Z7zOpcqpd6JtzJneMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187522;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=8yY7AtjAecWxyno1qSiV5RhTVL8FEU38Hugp04ttLVw=;
	b=Fm/bnKDAIwKL9Ki1tfT8Od8IDYE+rjPUbu6YToCCjf4iG3A9elS5tVZWMYBK2QjFxcG4
	 o86txYy2tcPMBjmieB1ktma73rycQC+xb2hcsRiMdFTQT/ZmQtFXndJoYSze1K26tNf47
	 dmIXa2AZOHoZiXb9QSkGThHXSxGHWPFhO1jMzeHYuc+UcZwSYovtWmQJeXYTcDhkkzROz
	 ScbYMpeMF3Y9Xx1n/wV5XfF7jq6OuRg4ts/tNYtLlsrBEooowYNaZgUQKEPc1ZrU+mu9u
	 0KkDwP+oKXVgO/CZA6tYYmQBXqGBCNxqSH4n6mi8AwFycqK4zHaoYyIgMcG+XY/8REg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD49A606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 18:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD49A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so795693b3a.3
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 10:45:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187521; x=1797792321;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8yY7AtjAecWxyno1qSiV5RhTVL8FEU38Hugp04ttLVw=;
        b=PywLzZNQQ7rQiQO8BUFW0F2yiMZc8718tMOJx9jaCa+rt+Vu4Uw1IYRC4b8d9mchYA
         Wu94CrsL73adsDmmdOTjMLjyOPpXk9lTNk7YbAR0nbXHuuB4CFnqVIT+3w49pDbvkQNX
         LMs8wW4lU5JVAnQdCnN0tQyXlMMrxe/23ngxLFcV34LUEJHcGM5Wykwr60+hu0Jmoe4S
         hIHDX98egrjaiQPVCJLR04uUT+GCY3gzvcbSj4wSiBiqAXzdXuOFmPL+MVTlDiE5YRR+
         JzpS0aaZs4pHAQQZdk4QrlX1RKTOlMim9hUV8MJnvWEPQI+Gpdt6Cpc7TgSwT0aAA/Pl
         s63g==
X-Forwarded-Encrypted: i=1; AL+hErGYgFoxwqaPqSs08mZ0b1KcppZsq/GCbzYId2yB+IfGNXaJAnkd38GQkderoHIIF0AUo0Z1oxvJbw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxMwGh9CmhDPgB3U1DDJ1V2kxojZaWYNCx9VBhY7CQPmX5W/Oy
	1Vp0EU36ubyKnQN6hXuMmH7+g8bI4rAGxb/GvLZN9w4dptDI842PKwlc
X-Gm-Gg: AZFdTZetZ/bwrzwZIL42zN5JlKP3VI2xKI+UpOUGMATeSq3QjlcXDdM/Z0rpZ0aM91Y
	6kNNsTL1MQx+Guvvpy0/elZi3OmX3kSna7RBA2Z0pJFeqNeHcNOWtwmf5xhPBiZxry4mHo3nE0H
	g45BgvwZ9m2weh8whzKxclIndy0ucZRQCd5/n5++7Q7VL4acNxoqwmQ8upe95lFo8o7MmIGp8L6
	HfS5fEK2aRHnwdpF5o1Ns+7/DCJvHuj2e0MeOXiWKfHPSSwdMhvBvS15kR050N4zg75rvuXFtgN
	eAaEyj7cSRfJv6iQjmIe6sBSv7SdNh1eJBDsBGZI5K9tQnKzAwqKBGl2Qz2B5xShd3RTiAasb7s
	MU8TLoyGFHMkF5z24sH1AV2gfdyYKiibmCZBhI4d5zhhCzQLGHhY/lWvh/6EhCIaCZppfeNpuTP
	IOUKJLOPtYbS6mFmv/J1CENs0mJjQgGQpEVln6IAEGqq7yvBfUtBw+xiYxssGWPntCniA3MeFYq
	yAzitMhIJ7okJjtmX47N1HKvqJN75TS136APJriP/tCBpzuLHofpthDpVrvyGjsmu9EcgFkeSK5
	Iwkxs3snjxFR3NygukDE4l8INCetHVdBircjfFsFMqcnmK+F4KLmX4pIQI6OIhe7Z/iIQrCgKPa
	blaQ9sEv5JQWT8tKqYBa76sPgG7c5O58KJo2hla/NDdtu6oik03nrXvD8j0mxVSPsYzc4a9s+Rz
	lLiLW0xALH
X-Received: by 2002:a05:6a00:1f04:b0:8a0:3ed7:93a3 with SMTP id d2e1a72fcca58-8e984122876mr3691112b3a.29.1797187520934;
        Sun, 13 Dec 2026 10:45:20 -0800 (PST)
Received: from [192.168.45.151] ([114.207.121.207])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e41esm1673506b3a.24.2026.12.13.10.45.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:45:20 -0800 (PST)
Message-ID: <55435fd3-e6b6-4e14-946a-3764910ebf93@marulee.dev>
Date: Mon, 14 Dec 2026 03:45:16 +0900
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Yongjin Lee <contact@marulee.dev>
Subject: [PATCH] usbip: stub: reject ISO frames outside the transfer buffer
To: Valentina Manea <valentina.manea.m@gmail.com>,
 Shuah Khan <shuah@kernel.org>
Cc: Hongren Zheng <i@zenithal.me>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

The stub allocates the transfer buffer from CMD_SUBMIT's
transfer_buffer_length, but usbip_recv_iso() copies peer-supplied ISO
offset and length values into the URB without checking their requested
range. The HCD can then use a frame range outside that buffer.

On mainline revision 28a23309c8e40d651faf4cc3cc9b71458a11b987, a
no-IOMMU QEMU xHCI test with an exported synthetic ISO IN device showed
a peer-supplied out-of-range frame changing a separate guest RAM page.
The test used a privileged observer to identify the target address; it
does not establish unassisted address selection or a privilege gain.

Reject a STUB frame if its offset exceeds transfer_buffer_length or its
length exceeds the remaining bytes. Check before copying the descriptor
into the URB and signal a TCP error on malformed input. In the QEMU test,
the guard rejected the request. The check returns before stub_rx.c calls
usb_submit_urb().

OpenAI Codex assisted with tracing the input and drafting this fix.

Fixes: 4d7b5c7f8ad4 ("Staging: USB/IP: add host driver")
Link: 
https://lore.kernel.org/linux-usb/179705376184.2692759.18314132770948104007@proton.me/
Signed-off-by: Yongjin Lee <contact@marulee.dev>
---
The STUB-only nine-line check and QEMU A/B were prepared on December 5-6.
The December 12 RFC v2 2/4 also proposes STUB/VUDC ISO request range
checks. This patch is limited to the STUB path tested here. A private
rerun package with source and saved results is available on request.

Build: x86_64 KASAN configuration, W=1 usbip_common.o passed.
drivers/usb/usbip/usbip_common.c | 9 +++++++++
1 file changed, 9 insertions(+)

diff --git a/drivers/usb/usbip/usbip_common.c 
b/drivers/usb/usbip/usbip_common.c
index 100f8920624b..ca0477d860a6 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -717,6 +717,15 @@ int usbip_recv_iso(struct usbip_device *ud, struct 
urb *urb)
iso = (struct usbip_iso_packet_descriptor *) buff;
for (i = 0; i < np; i++) {
usbip_iso_packet_correct_endian(&iso[i], 0);
+ if (ud->side == USBIP_STUB &&
+ (iso[i].offset > urb->transfer_buffer_length ||
+ iso[i].length > urb->transfer_buffer_length - iso[i].offset)) {
+ dev_err(&urb->dev->dev,
+ "recv iso: frame %d outside transfer buffer\n", i);
+ kfree(buff);
+ usbip_event_add(ud, SDEV_EVENT_ERROR_TCP);
+ return -EPROTO;
+ }
usbip_pack_iso(&iso[i], &urb->iso_frame_desc[i], 0);
if (urb->iso_frame_desc[i].actual_length >
(unsigned int)urb->transfer_buffer_length) {

-- 
2.43.0

