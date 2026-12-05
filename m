Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468968;
	b=mXc+/rvVqZTtPwH0dkcZ+R0LpMhAKY+b2M6PtpUkwsU0CUXQkuOh4XFiBey05r694ih3
	 iQqMuV74RIljsvEPg9C9Nv5qDwf4Dv6piy0DTiEbDbH+Q8AvzFOTDOU2ziNubUJoIjbQ2
	 LwpkKNjEL8CYKYlMRc9e2uLpV2Jobz7sWWrcYmRTVpvClcMVrC84RXF/jedoqCjo0W5Vv
	 rF2hfNyIP75U4AbLKuupN8h+F8VJPKifQMm8iF/5r2L+fmv82tYRzN7YWSNe/FQhwRrIo
	 UnFvzhlETTqrNu8q4HVulquADu/Qa7XkJqakpqG4vcc/Pd+Ej5+FpHfN9j3Nx9KtheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uB/gjZhnIVSzG+2vTKLecMfJkArkIkjmfh18O1r5Ug8=;
	b=vo/NVwzMNjvuYCenmTBSBVydCi7yZzeqF8dC3InsU2jtCf1rr9kk0LVEHCHMgFiSgh0X
	 ZtPvLBtX3gAH2CsQ/TVNJXwkbZOEcSE1mEBiJoIXUyQTGfLqkaVjMoRtt2z9MVqRZCtT2
	 jt/b9ZlUBP01mGW1vt9iKn++FAkJZ2xbTXgldWITEe1jCMANFuFfXik7FLezYD5KCZNO8
	 KRihsES3e2c3KlgOw7qCSEA+hmVp7fI76PFcv8AK99EwinljQ1fkg/x81XN7IqlHiG56k
	 KPzBKaNpPkSFkwddE+GZIWbOmlqiCT8u52BMqBZdVqblEMUoWOgdLREmR1S4FbfKN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuZMFtre;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40C8606A32F
	for <linux-usb@vger.kernel.org>; Sat,  5 Dec 2026 11:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40C8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AuZMFtre
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c71feeeaso2289807eec.0
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 03:09:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468967; x=1797073767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uB/gjZhnIVSzG+2vTKLecMfJkArkIkjmfh18O1r5Ug8=;
        b=AuZMFtreBC7RY9qfPNGySmfQXrJCvOes4AmMHbdbxh5oBnP2kQskTNVthJeqWNwJ1/
         dBoAlEJzl7B9DbYN/b+lzafWCTqw2RUA1fpPcgbXGQ0UH9YpNOhNP0eEKsZDUTs16wo3
         f+k5zi2CyLojrQ3d9I3XlglIzFvwCNaTulhp4glui8eWlwdVABgtyWLTjSc4O4Ami6Z7
         rsEBXm7bKmiCyPJMl5hAfCH9uoZhm3SorxxCorN5uN+PFhMPNLvp0xKz24EgSbKdIQPO
         RoP86HIqZr26ZljOYrOLV+Ys7i2eZebGZAHQh4OAg91x61MrAjLobYqAGZ9zu5C5Eryf
         S0DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468967; x=1797073767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uB/gjZhnIVSzG+2vTKLecMfJkArkIkjmfh18O1r5Ug8=;
        b=2CddWYQ5q9x3XRASG5Z/f0HlgHrcxoMKeppMB06jiLnwOtSXLYmXq0N51KwoS4YLuZ
         Hfulp7jtR6siW9Hmp4eVtkCEB9en8sR7Z5nJYdXjLgS8DO0rFySDJXHROLkjF+3Ivb1f
         fAnNqRyOjiMnjT8zOsRGxWD0Nw8WXf4D67OoYxRLtF84aYsdYWKMemHU6LKfBTJZ2ebx
         IbeRxxu1GBRzbtaeJu3hSULdYKXTPpKSskquellhFaADPfOSIv3CTxYtCTOLiOyHX7Ca
         uYYhvL3wdrq1x/CeAOfCtq7Gr6IroX5QxXBsXyIMg5hBzgc2+n+C9zqAP0Qm/HNZ6IG+
         0zRg==
X-Forwarded-Encrypted: i=1; AL+hErEG/CprqEV5DQyfkS6hXAtiR6or1UGN8j0mLYVspjOT4nwWZ7kKEZCZR9yPwYDZBJuHFSzgX1sJgR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUmj6NhFCVeF/azXT6W8E2IhTQkN3z+6KNSq9kp4MrWfUSRWPw
	SGZYwOgUQZ3COCd/a7ILHUyGeZOe5M1UvNO4YmvtzuZ3jSP7DsWSdERu
X-Gm-Gg: AZFdTZcLWcRTj3JL8AV52ceOnKXqTQXd+ECY0LHOxppbwOVKL47kVx9VydmFZqO2dX+
	dU/9eeHpDbs0bLh6J4UZC3AWaRIlvTUAtnqFPjvmrWMW4oj9baZzEN3yH0vD1oORXCay/IHRGVa
	h0Y+6SITaiIylKu7QfnKVi1ZFCHh+peHUo+Qg6UolQRHd+AMgnvcFnA2nIVFR18i26qXGWgHPnu
	ildLBXRsnkX0mU6XOlHxR8gsca5O/oTbhepsgliuUY2AxvV97Xd3lsXQFqcIavciyca+b1KYiEI
	soAoFhrfbw0OgWtY545uTj6g+gptF5SV+3eqhKM131P1ut/De4lBvBwXNurPz1lEVIcnp7bmwTj
	7QbtJ7rXUWSJ+TA88ssTbG6Qq9qMBOrhnxgctH+azQom85ahIY8A13FuKE8XawdhP3LutYEBzBv
	oTSXPv4orrM1z/2l5dVz+ihCCeokz0cQJ0H0d0VAXh9ufiB04NW4CBX+fTN+Gdhbe9ygog+mw3q
	Uc7LW9Fc/oV80Ax9/HoJfIXf92z/vx2uDnoEjx6UYaoSd6L1D0yYHNA2WKrc7uHO/pUOwwNgKUJ
	vi0bVVr2gXcG5kDtOYVRd12jGTT3hjRSu8fYKgHie4U=
X-Received: by 2002:a05:693c:821c:b0:387:2ecc:c5bc with SMTP id 5a478bee46e88-3875223f0d8mr5522102eec.41.1796468966807;
        Sat, 05 Dec 2026 03:09:26 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm16929678eec.29.2026.12.05.03.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:09:26 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 5/6] usb: gadget: f_uac1: serialize bind with a mutex
Date: Sat,  5 Dec 2026 11:08:30 +0000
Message-ID: <20261205110831.204588-6-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205110831.204588-1-vineet789thakran@gmail.com>
References: <20261205110831.204588-1-vineet789thakran@gmail.com>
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

f_audio_bind() sets up descriptors that are shared by all f_uac1
instances: setup_descriptor() rebuilds the static f_audio_desc array,
and the AC header and feature unit descriptors live in the file-scope
ac_header_desc, in_feature_unit_desc and out_feature_unit_desc
pointers, which f_audio_unbind() frees.

Nothing serializes this between instances. configfs only holds the
per-gadget lock while binding, and the UDC core drops udc_lock before
calling the gadget driver's bind(), so two gadgets bound to different
UDCs can run f_audio_bind() at the same time, or one can run
f_audio_bind() while the other runs f_audio_unbind(). Binding and
unbinding two such gadgets in parallel loops gives:

  BUG: KASAN: slab-use-after-free in f_audio_bind+0x2898/0x28f4

Add a file-scope mutex, as f_midi2 does with f_midi2_desc_mutex, and
hold it in f_audio_bind() from the first write to the shared descriptors
until it returns, and around the frees in f_audio_unbind().

Fixes: 254cb1e0d78c ("usb: gadget: f_uac1: disable IN/OUT ep if unused")
Fixes: 0356e6283c71 ("usb: gadget: f_uac1: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac1.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac1.c b/drivers/usb/gadget/function/f_uac1.c
index 6a5c00d3a8e6..012f8d4be0c0 100644
--- a/drivers/usb/gadget/function/f_uac1.c
+++ b/drivers/usb/gadget/function/f_uac1.c
@@ -16,6 +16,7 @@
 
 #include <linux/usb/audio.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 
 #include "u_audio.h"
 #include "u_uac1.h"
@@ -126,6 +127,9 @@ static struct uac1_output_terminal_descriptor usb_in_ot_desc = {
 static struct uac_feature_unit_descriptor *in_feature_unit_desc;
 static struct uac_feature_unit_descriptor *out_feature_unit_desc;
 
+/* Serializes access to the descriptors shared by all instances */
+static DEFINE_MUTEX(f_uac1_desc_mutex);
+
 /* AC IN Interrupt Endpoint */
 static struct usb_endpoint_descriptor ac_int_ep_desc = {
 	.bLength = USB_DT_ENDPOINT_SIZE,
@@ -1249,6 +1253,8 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 
 	audio_opts = container_of(f->fi, struct f_uac1_opts, func_inst);
 
+	guard(mutex)(&f_uac1_desc_mutex);
+
 	strings_uac1[STR_AC_IF].s = audio_opts->function_name;
 
 	strings_uac1[STR_USB_OUT_IT].s = audio_opts->c_it_name;
@@ -1819,13 +1825,15 @@ static void f_audio_unbind(struct usb_configuration *c, struct usb_function *f)
 	g_audio_cleanup(audio);
 	usb_free_all_descriptors(f);
 
-	kfree(out_feature_unit_desc);
-	out_feature_unit_desc = NULL;
-	kfree(in_feature_unit_desc);
-	in_feature_unit_desc = NULL;
+	scoped_guard(mutex, &f_uac1_desc_mutex) {
+		kfree(out_feature_unit_desc);
+		out_feature_unit_desc = NULL;
+		kfree(in_feature_unit_desc);
+		in_feature_unit_desc = NULL;
 
-	kfree(ac_header_desc);
-	ac_header_desc = NULL;
+		kfree(ac_header_desc);
+		ac_header_desc = NULL;
+	}
 
 	audio->gadget = NULL;
 }
-- 
2.43.0

