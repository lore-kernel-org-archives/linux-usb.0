Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468941;
	b=aZVoTalH+eZ+gF35VurnB2YnH2ZD9Sn0bZ3gNLw4h2s7buX645a2D+7oKaflwk33KjWr
	 qkptglGQb7lqM8TT3pWlaaBTu2IqXbYYgwEe4PuigyNUODDXcBxxIuWxUjGekPVkDAKom
	 jhuOx1UB/0yjylv/bWTFQhZ2MG+GfZLEAWF3htir+EL/odCxtn+XwKI8CzovSGIza7xiQ
	 v6Yz0Hr5W86ZQeNpOQRhIt8/7wbcMItp7tK2iXWLZ4HeDOVHsQRFoZEsteUPYMlqo2gLf
	 yQUUp3rEow4gtoQdJ4yXOrVXOCBlupyV7Eez02YrB4GXy2LxICpmL6OcMdstUYIiRRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zFQu2NwpE6KHvkRRayVi+x5ktMeORPRY+yWPTO/Ql8k=;
	b=2UEHYwb6zkgtMypKSrn+qXKoSNwO5Ah4XVjrW2dU/OPAX6JcDWpEvUbqogm8lpSkJfH/
	 n5kH6E5gvcFnEIk6hTJugF54y0nc599EwjokHMOFW8BX61P9BotGvsoDQ8urVctFzIpCB
	 OYVeanxb2OO1yq5sbUC8ct93isUKOCkiYH6yUlFvI0lzj9c13hzONs8UipHc3bNrITowV
	 IYZQwaz56TFRJl8+4G+SnBsOKvO8GwbszGY4xphCnf89I1z9tN86CtKUrYH6Xiyzily4T
	 WfvlNNC4CoWLEPqLyw9OXC1yg3lDhKnGdiseDkfS++MEb01E7pqnbWvMFARwQnd0w4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taQp+RtG;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D22D6606A322
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 11:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D22D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taQp+RtG
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385c497bf94so4273985eec.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 03:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468940; x=1797073740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFQu2NwpE6KHvkRRayVi+x5ktMeORPRY+yWPTO/Ql8k=;
        b=taQp+RtGjoaxq0secDCz5+eOiaxB4655zWsAxLn/sO+9JphriQtfbXfAPnfC4uCpJO
         U5kW5MKrysSPgE4+Z5vaNcg5XD7vyDFy3NjXSxXQmsDpOZrHNDReZzIVOyw8bW23Mr33
         AI4kIBIseLju8yNNfR+/tUllXpbL3QWFLJLFoBHxgLIHDHRNIW7yeH+fyH+aUnQCz1xK
         /LkyhSAqLZvfSyeATf63DbeBOTt6LjaMzHcgCeY+x8DgtYysBVS1H4n7wHBfugfU8ull
         vX8a0TfF7iZCAZ6vYk2Q9/qSZbW1epbxsRjSddizgnYa96HVuajXmTmjiQlzjxCJL6Zl
         Scuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468940; x=1797073740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFQu2NwpE6KHvkRRayVi+x5ktMeORPRY+yWPTO/Ql8k=;
        b=Yttn8LCUaqzAEj64sJ0pwQWijz7YO7ZclPZqtM/KaGEQHwLw8JYTZz6N6iIxQCzENX
         hYfekXMEUoS1R93iPZ5A/+kW3YYT+cC8lpcw+VRYeUnoi7BuInGWzWVvm2eWtDai+9Ec
         09r8gpyrUZWbq2ngixVWVK/+38ElLiXfq+tx1/6F98C5VT4+50bm9mctwpnCk6Fgp8VB
         F9rYU5ncERwbkG5ajfvQeAGzVfsRWhk5AligFo1nH21B1y75MXYhBaVjWMA0AEDBjbfr
         e5QDaZsOD5a4Ph2rvE0j9Suyl3rjKFdFCpVn0a1Vykojek9vVmd6DQjo53yInUF5QkWH
         kKFg==
X-Forwarded-Encrypted: i=1; AL+hErENxqQUmDvoeNQ2t7BhyCHIBe3+ehtklg9Dok6JUOQXTNq45Pl77LEa+WQgCd6pIEA+6EHg1EQu57Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXwPOh1m75NJVJAR/jdXuhcQU2gr170MV6Pflc6jJ47fiMHrpl
	/ZSV5RECGFFIEdqmVZ2o0z3qCghrkBHrGBvzZca2L4PFjwWaXJmlHkAi
X-Gm-Gg: AZFdTZcU2xfvxZ1vsPGtGIzCQw0vz+pZXK0yfwI7kNMT/l6KjESnU5NsJVtQ2c0fNIM
	sgZiuzM+P0HJkmc3QZYH1JQT9xgt0Shi6ku5zeE5MmIWZO2sDJUecIJsyqqKvvKGFahR0UeWU8U
	XQBAasJ5WEF5lmCM0wEVf+nd5n8I2+E6bPyqKAQlUYhJe53fem/MEg0Mk9zN2aVRpvAzYkVmLft
	WXwxn6vlJQsf8SFLW3EC744FLPMXgLqwOkwYRhG4l1oI1LxRckvpPcT55meV+QHP4z1z8S9fiCF
	+6sFZ3xEp8n9iwOUCuw4pLRcI57autIkA2gEao+pYGG8+tbyDmR+goLic8uz9dgBVTPO+dD5wky
	XE/mJcynTt/QDSqTQUwX7aIWkhipQnPGi4bcto4VluRcphw8pqBykmyUFFPGay24l4oDufd8Xq2
	X16KasOGwdubwtrRkOBjikrw1MAT0db2KvgXDCSd3eCr51p1KEyeOZannpSbuki4K8578RmORc4
	aGN+vSOJZ8X6QQw4DnlydSapHqroFoWB/9R+KU1J6lAt/4WDaU/2FtKDA068w+fFjNtMjbCn9NS
	8fnJGfmy6PSife4IYvx9bG+l8oj/VdqEXXtnUI1I5pwV8viAPzQ79IC1SBEd0HsY
X-Received: by 2002:a05:7301:1804:b0:386:b0ea:3263 with SMTP id 5a478bee46e88-3875222ae8bmr4787545eec.40.1796468939892;
        Sat, 05 Dec 2026 03:08:59 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm16929678eec.29.2026.12.05.03.08.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:08:59 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2 0/6] usb: gadget: f_uac1/f_uac2: fix descriptor leaks, NULL deref and bind race with multiple instances
Date: Sat,  5 Dec 2026 11:08:25 +0000
Message-ID: <20261205110831.204588-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

f_uac1 and f_uac2 keep the dynamically allocated feature unit (and, in
f_uac1, AC header) descriptors in file-scope pointers shared by all
instances. With more than one instance this leaks descriptors on every
bind (reported by syzbot for f_uac2), and once one instance unbinds, a
feature unit control request to any other bound instance dereferences
a NULL pointer. Binds of gadgets on different UDCs are also not
serialized, so they race on these shared descriptors.

Patches 1 and 4 make the control request handlers use the unit IDs
already stored per instance. Patches 2 and 5 serialize bind with a
file-scope mutex, as f_midi2 does. Patches 3 and 6 then free the
descriptors at the end of bind, as usb_assign_descriptors() has copied
them by then; in f_uac1 they also become local variables of
f_audio_bind().

The mutex patches use guard() and scoped_guard(), so older stable trees
will need a manual backport of them.

Testing (next-20261127, arm64 QEMU, usbip-vudc as UDC):
 - syzbot's C reproducer (kmemleak on): reports the build_fu_desc leak
   before the series; runs for 180 s without any leak after it.
 - Two uac2 and two uac1 instances in one config, bound/unbound for
   3 cycles: kmemleak reports 10 leaked objects before the series and
   none after.
 - Two gadgets on two vudc instances, unbinding the first and attaching
   the second to vhci-hcd: both drivers oops on the first feature unit
   control request before the series. After it, snd-usb-audio enumerates
   the device and creates all volume/mute controls.
 - Two gadgets on two vudc instances bound and unbound in parallel
   loops, 300 iterations each, on 2 CPUs with KASAN and PROVE_LOCKING:
   before the series, KASAN reports a double-free in afunc_unbind()
   (uac2) and a slab-use-after-free in f_audio_bind() (uac1). With the
   series, there are no KASAN or lockdep reports.

Changes in v2:
- Add patches 2 and 5 to serialize bind with a mutex (Sashiko)
- Patch 6: make the f_uac1 AC header and feature unit descriptors local
  variables of f_audio_bind() (Sashiko)
- Link to v1: https://lore.kernel.org/linux-usb/20261203193217.465889-1-vineet789thakran@gmail.com/

Vineet Thakran (6):
  usb: gadget: f_uac2: use per-instance feature unit IDs in control
    requests
  usb: gadget: f_uac2: serialize bind with a mutex
  usb: gadget: f_uac2: fix feature unit descriptor leak
  usb: gadget: f_uac1: use per-instance feature unit IDs in control
    requests
  usb: gadget: f_uac1: serialize bind with a mutex
  usb: gadget: f_uac1: fix feature unit and AC header descriptor leak

 drivers/usb/gadget/function/f_uac1.c | 116 +++++++++++++--------------
 drivers/usb/gadget/function/f_uac2.c |  89 ++++++++++----------
 2 files changed, 103 insertions(+), 102 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.43.0

