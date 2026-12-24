Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156338;
	b=smaLYvpkkf621B9QMzu3QyntziQCgi8tJCDLdFuFS+og4mGTgqP7u1yOOXtX2nn4c1y+
	 80W/L4RlJSfIWONEGg+UB/jRM83w4Dn4y2hx1mplftf31axzbL0G3mVzwP4K7i6numbeW
	 ilvcoHBYYZGtXwjpzZ9MMtveh+yyimwJa5N9cO9uZ+nYcWwD0dtlDTSYOImQ/pnQf+hHR
	 tES4QPsOR0WMqJNRdQku4iQ1GIhORE3MGr11R3OgEkbFh0Q1ure4pAbzfbgQl+jSaI+fr
	 FKhoh8lkMqWc2FDyvAamEAETqNbIvhUDbtQrhLHgbJQ/dOfYksfI6R4wCBSJy6wtItg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2FMRhbZcsTkEO5O5L+BzvYdQmdJ26BZ6MDsq4Jw5Kf0=;
	b=UkErSvJpdzp72YvQaINHzoAsCYJJBTEVADE+OQkwVM/W8TWRtLSKF8sw0YKYa86h5q4u
	 sUaP0wPfasucJE0M3LtGPhvMytwFHf3+XuOmu+/H1tkQgVf7IfcHng7cYU1mTtIURQ0aL
	 3jHJbHaN1hTW5+iGyvPEeyabAFSe6JkHjJ3xqreGBivGN8ehmdurV/axHt14oOsOegxk0
	 qZIfQePZ/8lAOQEtkJcQLIA9+dTGR/ebOXawpCT6yQ3aRHMzj63p5l7ZLT1SuS/0QOxFX
	 mWvQXl6gW6w2i2COQiTZHfrg+MgMtSI3fqjdUakeSkCY1O2lpi0FdllE2L1pDidAAvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="ov/sSzDq";
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1F6606A31F
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 23:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ov/sSzDq
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9248f394562so31602376d6.1
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 15:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798156337; x=1798761137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2FMRhbZcsTkEO5O5L+BzvYdQmdJ26BZ6MDsq4Jw5Kf0=;
        b=ov/sSzDqJuXc2xGCs824/8g+RQWDQAYzmHYy8HWsRmkmJhrJkF/fcZj8+Azqemhfju
         nSD/cKrjWznk4+RSsNrSU2IiNfDKoe2P5Plp8s+2/pPsnpSCct683hdX8FMHo5mm8gn7
         zQcytvY+hwDN5ZnGAsm+aacDbMezX3aOVN0am6VIWNTPC0M/W9YUVO99BnlYPvTw12JV
         LTAqDQWA8vlF8hYnWS+gFImapatyJSK76khHaxlzWj0UGcqVscPIexHHB5Q2AgCn7GmF
         /4m6JIX0DGuMu9sryGK7s5kYehu9rF9vdq64AorAIFtJ08fHm1nYzBqk4uWNZSfswaxu
         USEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156337; x=1798761137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FMRhbZcsTkEO5O5L+BzvYdQmdJ26BZ6MDsq4Jw5Kf0=;
        b=1AKMISgl47aIyYvpQLWJoAK5m37U1p8TWjppIvXOqqEI1jiGk5hqQjiboDJEa739LF
         rxfZwXcwjmY3qJ5PGngc0yqk/XOqci6a5KIADrVkfcN2cgxtkAzG7hs+R7mU8vl8MK9Z
         xo+nOK6wpEr56C3+VOioyqlZ6s6ScDZSVV/KeG5/gwGwGFlUy8WIrpgBKHUIhiKqCODw
         4f+4Nc5OOIf5B64T2yStYoAOnG8/OZh5G5w22564bL2fNVlVpD1sPzp0OOJ2gRvrnD+T
         ICfmMmjdstsoHeeivX2jX8xQBOL3A3KElxvVWHcObGEWSKgLKH7xb6XUswwz5kA3tEJj
         FxKA==
X-Forwarded-Encrypted: i=1; AL+hErGWr1KaRF5WQCa9MU8M8RE0Nelgse1TAA+thapjwJK/Nwq0tHi20gfs1lZKEjL1aE7fddElskM+/ok=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/raZqprlkGJRQ4j+PCNeY90j3hHQifpAh1+UWzVZGBgAtcKQF
	+h7oOxJdA4ncK7oF6vYhXDnoPuD69kUlQBufepQPBOUxccsi2wO1jSkIfJ241093LCM=
X-Gm-Gg: AZFdTZcKi8Z418wDfQRpvMZvZdhQywmR0TphNvT+rwBMvslWnyQaaktUesZntCHtwrT
	uOpFfgZVDy6kJsIKQDkxBMm0gqLH6sSY72qai13XvTAcvNa6SJXZBnIAZEv6K6xOZboGckBVPzK
	9Rw+qxB5SAinT5VoUlDFESA8ByENpv/yrvybhgLUZ+tq4AtbBYgrtwVdlmSvw7731P24BJb0ud8
	pEKgjGkQTY3912itJqAb+AxYmV6C0n/NJnlu2lyAFTxB0v8aCOV1lvoyJ7eUIhEYxO1MkdIqzCI
	YkfxwOsxw6vwmdHMXppPz9cdJjzMqXkrlHUzWRuqWiZEWqdppG4AISHWTr2dwy4bA2uX1fn7Xln
	gQpeuOgDwVQpY3BsZvihi2Uk5Wnf/EelssLZp9W5lTWB+wbEhm0VnYrLOsmr4ZRgwaCLkwXX04l
	KUU5rEIQrIhveEDSLQPUC1A8DEox4MUOssa24donUSkQsyrt0HXbyF1NwRCwo4Idw33P5OVoj8l
	px5iO4EvihUY4WTdUnbyRkt0xDh5hzJR9JATzdrbVaCySbVbmfIzmN66ZIIJ8ONkUa1azAVvo9U
	bNa+I6LVMLRIMcjVvP3kVQQ+XnU=
X-Received: by 2002:a05:6214:4b0c:b0:924:975d:52d0 with SMTP id 6a1803df08f44-9249fcca468mr196603066d6.11.1798156336707;
        Thu, 24 Dec 2026 15:52:16 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm139890546d6.9.2026.12.24.15.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:52:16 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] usb: typec: mux: ps883x: omit CONN_STATUS_1_DP_SINK_REQUESTED on DP Pin C/D/F
Date: Thu, 24 Dec 2026 18:52:10 -0500
Message-ID: <20261224235210.29073-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ps883x_set() currently sets CONN_STATUS_1_DP_SINK_REQUESTED (BIT(1)) in
REG_USB_PORT_CONN_STATUS_1 (writing 0x87 instead of 0x85) for DisplayPort
Pin Assignments C, D, and F.

On a Dell XPS 13 9345 (Snapdragon X1E80100) connected over Type-C to a
Dell U2720QM 4K60 monitor in 4-lane DisplayPort Alt Mode, live hot-replug
consistently fails when 0x87 is written: DP AUX EDID reads fail, LTTPR
link training fails (-6/-104), disp_cc_mdss_dptx1_link_clk gets stuck
off (-16), and the monitor's internal USB hub disconnects in a loop
until the monitor is power-cycled.

Omitting CONN_STATUS_1_DP_SINK_REQUESTED (writing 0x85) resolves the
failure completely: cold boot and repeated live hot-replugs across both
cable orientations attach cleanly at 3840x2160 with zero DP AUX, LTTPR,
clock, or vblank errors.

Sending as an RFC because I do not have access to the Parade PS8830
datasheet to verify whether BIT(1) is a UFP_D/sink-direction flag that
should never be set for DFP_D hosts, or whether other PS8830 boards or
docks depend on it.

Fixes: 257a087c8b52 ("usb: typec: Add support for Parade PS8830 Type-C Retimer")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---

Notes:
    Tested on v7.4-rc5 on Dell XPS 13 9345 (X1E80100) with Dell U2720QM (4/4 clean 3840x2160 attaches across cold boot, same-orientation hot-replug, and 180-degree cable flips without monitor power-cycling; regmap 7-0008 verified at 0x03/0x85/0x00 and 0x01/0x85/0x00); build-tested on linux-next.

 drivers/usb/typec/mux/ps883x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 988c7a6b259e..e93be3ebd246 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -277,8 +277,7 @@ static int ps883x_set(struct ps883x_retimer *retimer, struct typec_retimer_state
 				cfg0 |= CONN_STATUS_0_USB_3_1_CONNECTED;
 				fallthrough;
 			case TYPEC_DP_STATE_C:
-				cfg1 |= CONN_STATUS_1_DP_SINK_REQUESTED |
-					CONN_STATUS_1_DP_PIN_ASSIGNMENT_C_D;
+				cfg1 |= CONN_STATUS_1_DP_PIN_ASSIGNMENT_C_D;
 				break;
 			default: /* MODE_E */
 				break;
-- 
2.56.1

