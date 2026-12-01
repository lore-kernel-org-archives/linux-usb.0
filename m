Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122320;
	b=ER8YKtwItebbGs/qWdFJqZPWKlU4pgMhZiKkyxB/4F2chSC4Svm+QDK4Ni6UdFBG5Yj6
	 TMidrsyV3u/6CCP72dKHrlHwQgM6iEGIzrn4dFUNQ/e04U90YgJ57DPWuN6uZt1OD5E8z
	 eYa/Wj43EDqa+XoxdBTJ8YyJeNttAMbnb7r4+R4UJY1MpPV5Y2oro5e8iC+70M94l7Hen
	 B+7AkiPQmxqvpHUvc4hirH4WawAUYBrACkiIx8upnQ1Baw9i5RZ2OSBJhLLUAmapgZA9w
	 9D5AG3NLU6dIkFWf6EeJ4eMejXwc/RqYFyVv9HMVEqunv1EwBmevMukFJL36gqnpv9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
	b=vzd7bT5KgVX7qsAkX+J/S3phe+dISfwx4pD8MKaYlnC/QHFL25fN36na6G+9Ior1CR/b
	 K3F1omxx1tiQHNkpBHgrgnJ8QRD6XDWuAxjtSC9tFji8hRW1uIDMOsV4kJAcWSmyD9FVn
	 v1fhFLxcqHtA7E/yekhNTumTba0/153n0e/1vxvOPJA44+pR9FUz/1XuR3bJpC9+b0FQe
	 kdo8IXirVrPEeabXlfkc4LiUuraPvWOlumw9zafJB/yjvY1GvI+PWMbTWef/u7YqzYH4C
	 O3rSrLKBZ2SDYGwXKSzkomY+zYTKaSdzbgIJPnqLPf9ooX6r4tcmTb3tqYqvdrZvT5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXLFszeO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A790A606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 10:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A790A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXLFszeO
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-844a8bf7e25so6457347a34.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 02:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122319; cv=none;
        d=google.com; s=arc-20260327;
        b=J2pMQOTXPghym8ETeD3NiMk/hkS0oj+L9joo7j0tNR65B1NLsdShgv1BOdbQjZ/ZOU
         JJuJHy3ZflLgeErH/Jv59W4P7iFJLrOC9nR5595Q0WXoevcdhOz8+hFuqD1oz1pZ6NZy
         ZdKUVphBOhfS9ceNuF0ZhKmJjOSXmEqomtDP4ZxC9ChsHTXmKO7XGYY5DFHjzRfPIKk7
         RITsII3Ryf3zlYiv4VkTqkAoCO5dq1onecm9jB6YIn7C1ChK3kQIG7QZK+wE+mbxipjB
         m1DZYB6Zbz6U49mzCe+0wHZQORWU5Naiz2E1Z5GyyS7lQIFmp8AgbIGHAOWz0HhBQrfN
         0rFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        fh=OPQ4A7g3iqpI6ffOia/oQinKnZ05/YmtlILUUdHo9WY=;
        b=j3b/KV52FJ9WIIs7QFzkqqAhW90ah9v+jmpP+95mNuocfAIrCSVTlDVZd2V/KD9LJL
         MDBeUCsVOw+BZ/ICjuGulMyAS4B0bt6a5ZGK7O6lQUz0x2chfC5n8TN8xe2WhBLrQaoP
         YTL39p6/6B/0+eAqf8x5+auYWxfNU1aoytQZ60cMHfInFlwS8Fhq6Rvpbw2e0yd0AJIR
         qdu6M92PfiLOZ8NFUs65U2x6C724pnaqPKKgFoi4M6KttmSTGiyAqAAUNs6SfeAp96Mx
         DwwTz9Jt1Hth1x0Of889A4m/pwlReVOdFrbESfJ4kMmCNxJ9ET7pYeJ4IH0mKTZ39QRL
         hg1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122319; x=1796727119; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        b=RXLFszeOJFN7ws8RqTRZC9ocsdjOoTRu2bFevEohamiXNRRsbdfN29tMdvyQpnKizH
         lbwTuSyhxPt6kSF0WgOcw06XXj/1bGyZ0PV5erLsz8wKuKkVxvOPNyj8OrIofCDvUNbe
         TJHScfAZtdnfWwKZsNcbH1L5UZ0kF/e8gNFuhErKlh3ziPTf77KUX5hwCrmNP/McKpU4
         prs0vgcJ92rH28nqpCbB6qOI52Zgzqv94cSKmvK4F05fFpCXEfu2nHDFXG4ky+wLpIan
         RPvPDmw42ZYq01FJ9s9hayHb2AbjcFiyD06jA/h+fqoBQxSsy33OX5Bo9Tm7JgjJN8o5
         Lujg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122319; x=1796727119;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        b=uF1psw2bVN9id2SCN8R8yvPecRWFN5p5uSx7Rp3HAW9+JsLsSr9DZVjzXrqLca5zo7
         crq1r7dXuVk1dhKndRYXDk3nnJXWXvJUjg/aci1Sq+iQ6r6rX4kjPTA59qgMOgYv7Vt/
         52KNxe//gG3EwHotzrVMdYVOipUv6AyvWeC5m4OvIaGZ1wyN2e6Q5jundI39Yh2qv3ot
         VfzoQIG5lkrpjrJtxgODjZr9yvXeJZk1uiE1eUHxHwU81skn8SiE5d/xiB16wSgdXmw9
         expgF4z4YurURrQldYn0lxzq7KPbbnev2zscDqn5IIpIQHmZ3VO7L4+ltwnSFmDLN5od
         wgYQ==
X-Forwarded-Encrypted: i=1; AL+hErGjjBtuMWlod/s0hgiMqu3xIXFemf/Tyg9iQWFmSdWXlIHe3rzKHzP3r5s9uD7WXxLRu5z5Sa08Lmk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WXQqKAjVmAzifpcuYpwwHAWu4JqftsNjXUH8SJPhPdDCV9RuY
	63SfZeqPwlz7S6qAyosxn8qCTrxKSHdB7Wfha18atbcSwevvWvGUGscL7I7N/eyEODkeGpWJcn3
	cNt+cH/BTQDg1+saoQDARPd9/tXKTlD4=
X-Gm-Gg: AZFdTZeQoGHLzxgHLY7qh2GT8mDJHwOJKaq5vf2xSdyBRzd5QgULaO4VGaqdL/BPjMC
	kiTyMCcuiWk6iaNbymHlmU9JdILhdEjj7PiOHPfHS2eXJHiIVvzTQlmv2Gs2wHwgoZ9OdsKNb34
	H2H2zHBSiAJMTCyGmO/1c3vLe5EXvU24E48BtxeUC3pYF8AK2wSJZQH+BjxO+3abdi7s5rLybG/
	Bg5a2tylqLGEF4DdrjbFGGpt63Jqckge6X7r3H/Li+hp6JYhefCUImnj+sjR6tNTIbtjTlIQZjP
	s2Oaq1BCbGrSCv6Vo+lr6iUsnYAuGfceXAkXvylo1zsBFkqt0Cv27b1ZfCxEdVjRVP5AVlSuC+U
	24Wp4yQsXCEXhgvcROluzUY6X5SN/OSsz+xHVJ5NymOkfHt+iF/LXK4z7glEGdgZLtA==
X-Received: by 2002:a05:6808:3193:b0:4cb:f21c:a794 with SMTP id
 5614622812f47-57a0ac257d3mr39795770b6e.28.1796122318680; Tue, 01 Dec 2026
 02:51:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 05:51:56 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 02:51:44 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lee Youngjoon <getfeus@gmail.com>
Date: Tue, 1 Dec 2026 05:51:56 -0500
X-Gm-Features: Aa3M54pivJnHO7ePPmprNgaqqP3t_iOPvscedcgBJjkIt5ez7U0HqvnY6aG6R98
Message-ID: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
Subject: [PATCH v3 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The Huawei MateBook E Go EC reports connector changes (0x21) and USB
port updates (0x22) on the same threaded IRQ. A failed port-register
read can cause an empty acknowledgment. Waiting for a USB event inside
the connector callback also blocks the IRQ thread that delivers it.

Pengyu pointed out that the proposed EC acknowledgment fix used a fixed
port count while the UCSI driver read the count from the EC. In v3 the
UCSI driver validates the initial D3 count against the register layout
and uses it to select the port. The parent writes the resulting mask
to D2. This uses the existing D3 read and preserves the zero-mask
acknowledgment for a genuine empty USB update.

Patch 1 replaces the PAN ACK patch in the platform series [1] as well
as patch 1 of the previous USB series [2]. Please drop the earlier
PAN ACK patch if taking this version. The separate short-I2C-transfer
fix [3] is still needed and applies independently. Both in-tree users
and the EC helper change together in patch 1. Patch 2 retains the
two-second deferred recheck for each connector.

Changes since v2:
- Derive the active port count from D3. Use a single byte stride to
  bound that count and index the port data.
- Construct the ACK mask in the UCSI driver and pass it to the EC
  writer. The EC driver no longer needs a connector index or sentinel.
- Rebase onto usb-next. Keep both patches marked for stable.

I cross-built the arm64 Image and modules at each commit. To exercise
the firmware interface without reconnecting a cable, the host test
supplies D3 replies at the I2C boundary and records the actual D2
frames. For a one-port reply, mask 0x02 produces no D2 write. For a
two-port reply, mask 0x02 acknowledges the second port. A real event
with mask zero writes zero, while a timed-out recheck with no matching
update sends nothing. The tests also cover changing port counts and
pending timeout work. The short-transfer case was tested separately
with [3] applied. I have not run this revision on hardware.

OpenAI Codex assisted with source inspection, implementation, the mock
tests and drafting this series.

[1] https://lore.kernel.org/r/CA+m4KrC4-oEkg2_+_B=kn5ObqAd1ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/
[2] https://lore.kernel.org/r/CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com/
[3] https://lore.kernel.org/r/CA+m4KrCviR01-RnsX2RkaCUr_iXHbQjObtdiUmRfZm8ooOGWYg@mail.gmail.com/

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/platform/arm64/huawei-gaokun-ec.c     |  16 +-
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 147 +++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |   4 +-
 3 files changed, 97 insertions(+), 70 deletions(-)


base-commit: 9357829ac604c28510b71b154cb6630af81226ff
