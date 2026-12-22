Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797970172;
	b=HjYm9x+6TLJAuIY2UW7r7yyjuOP81v4vjWQrg8mOHjl5QZ8AlYRDeRFZVYXIVUtE1Fpi
	 YyXMlai88BDQYTHFDT17gZfTZj1RRMc/Yx0kwpxf2t011yt+8Tgir0WZkDVZ2lUvEWHig
	 rkd0uqaxX/eVOa65K791MOZPG1TcAudQru89wqDPKWF0BC7d+JWEvgzXGzp9MynDbO4Py
	 oCmuyH9i6tt/0Y5fh1qLzDf+/UPe5Q++SFLoN/LLLmSjVcnO3iG7tIgc8FeIwspgTZQWj
	 yyFRHX7eqcU+UI4i3V7ecmW1PJrGEN++CATUYMkI31YvGDXsFBl2n7PC0mJGvXaaNqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Fe4MbNR3/4UuJQLtjQgcWhVIdxv4HyCPo1FtFN5N6H8=;
	b=VselySkdwGyyJgG/+BrJUoHRw1DEd26YCihCahFHadMD3kKfIb1+46eGowApszvqKooY
	 CSm7zyf3K9THjXOKvalIkIjXMJSuqg+fJrpZ0pmytTwQFd8iaPbL+lg4LKHPqdsEi+dOp
	 vhMrlFh3B5iNwUCk++CIhl9e5midzLlecFbleYsOZSNcdM/CstuxKV35vn7rgoXw/V7gl
	 0PiyoDvz1n1Ij/CcA3j4ccOULkgTj7OoPnrQl3myQuKDcENERKT+NqHSyJLSUr78GrQk/
	 YpXFpdxbdwwTuLc8g9tqm6ZnMyj0o05d7bP7VKH4sd/AolJB3Z/msWZEIiLUWV5vOvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQx1YKM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324E2606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 20:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324E2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQx1YKM7
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-721a72788bcso420127eaf.1
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 12:09:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797970171; cv=none;
        d=google.com; s=arc-20260327;
        b=NiTkIOWKTsFgCYI15V0YIRZX9t146kBzef8+x0J0GZbr15Vnw1v5VyyLvo84gj+Tyb
         2HxE2t54lMeLxich7lUokG+t07zvmNmgulze8Pf2GG10AW1BebzoNat3ko4EOjQnk28Q
         NmjY0QDXuXLFQFCXRkrk5LOtVgUHK7fWhlCz1R0CgNPx57VuZryPNcO4hXa7lCS88pkC
         6/zHzTZX080Z/uXARXTLerM/wqhI2PAjzlAqWXInuaYvKlpe9qJMXo1sqpe5WJFp2tB7
         eVed8m04b9M1hx/W/tcR6DnxLZts6HcwytIO0w4w2k7LiXurLBeqjUmHOS2DJJFTKhjg
         OobQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=Fe4MbNR3/4UuJQLtjQgcWhVIdxv4HyCPo1FtFN5N6H8=;
        fh=SDH5koaFlI07y4N3mVlkrKGphBoOoUYmLfsdHYuf72o=;
        b=Pqo3OlaMMR1vNEPMbCS+fWG9/EB344RqN2YzzFcGB9+rZw/YtX4uozhErYTorbXdFq
         klQFcLUlMPiSRm7FF2k8PCeeFAdYGcqzuQ5LJ/n4fjhXANBvYZIMmVe1D2CtCcWz97qo
         F+on8bk6O/f4x1wPI+hwjiDfdtwE3D3H4LiI2efb0ocA+lQgIOeBeBByL3X2LnTSNBqs
         8aj2Mb7pADpaRPX/WvGLfeVDBfPbH8Yfd3QBZPujtAGhuDo5XW6WU22BSO2gJhjdfErY
         mVj5khvfCmKs7yW1WAnqg1IJnmNvoNm8VaqkCGvIlo0eNz1z6B1UEwsXrGOrmRdvGITN
         Zivw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970171; x=1798574971; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fe4MbNR3/4UuJQLtjQgcWhVIdxv4HyCPo1FtFN5N6H8=;
        b=PQx1YKM7GxqyXgrGN2y9Uk4Z7X3a0+0aYMGo+UwUq0tPS/CdqcBDX4GjarAgPQcWEO
         9HR8iAHP2g2qDzqZiFOOi/F/FWKmIts0tkv/1biP3TyGflZHn+gS/7ArUKhtYhV1otD/
         HfMp5rpubaAFcxLacQb2Ke1rY4wvcsppPTWxPnfvWsTHHFO9b1dUYLb3gvRx7WtWSEd8
         VjcK9TjrhFMZGlAWb7IXSZMBLJ5BQnJQJSPkHVWlz+C114aoDcoqxxLgqdif1nMwKdOK
         BtHdYoxl/FUHgNmhfIYp9KLhPB6x/3EvgB2OqW5kcxZG6T3ByXlRxL+fpI8Ndal18Ap6
         zOWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970171; x=1798574971;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fe4MbNR3/4UuJQLtjQgcWhVIdxv4HyCPo1FtFN5N6H8=;
        b=pAz1UfqWsmqzPKnomQBPosLDJVGJGlLvLDjeWxBXunRAjf7W6eeMVyOfDq5xpK78v/
         8/dc7mHuPGPWvkHzak4hzY+ARjjgJUsRsFEl1zgc8SnF7b85WnNlSqQIj49Kp4zZw0NR
         cA/LX5wm2J5oJH6CB2GxMZ8vHbJX2leYNmo1vHhKrTD01ogOlKoS9iLDuRtaKzUp1+fS
         lKNSAjCOCuZ1pSEjKWT0ctn1MEqEquRLaIVp/SfSlx7fH+A3KoLrK2tBibJwSNdojr/m
         6DhT72VN51REBBfrg+v5Lk+MioCy3ygouyBNXBnOy3DEcHqBDIwTzUaiUO+McYcJrdBs
         fSyA==
X-Gm-Message-State: AB4q+uEOCn2378C+ioDFIbjh4hIC8DhGhvbOrdyBs1XG0S5ErUfGEGHR
	kONcDDKVzwAvCU1TF3tknBko1pPZ85qBkb6QelcRJ/3/936MHQutOvT/B+ojn9sUwjERvhpQhbU
	WNPHQmHG3/j8rYYBzmPhz+PI+aV6CEYk=
X-Gm-Gg: AZFdTZdrdz7V++X50hWoFhyIsy6ZEZSVrxYzuvukdsI2l5fDbxGz/2BMRlQbj08JFk9
	jvTRIp5GJz1hvSZODxP59T+R6ozT1X84CpR+fg+rVSXESPsJKBB9BCAIGdDGwCt7vEKdE8JVMVK
	IVXx9+2uyJflvOdumotUlLIBog3uK2rZ9CTJBPbc974oN0Afsm5ij/2UZDQ9edNoHbUv18v/TJP
	bcVSLnxW+wbNXk68JRHWPckarUI/6DpJQGbgWqBF+EnEQP3QMJKOOfypnwMsw0Kc2+rM+aS7XPB
	Ivoe8y+0LptWoxt2OvAha2UsWVXrNDPG5z8odlLhdfag3FQQm4XUr8YMJJkIsWbqAiT0oamLHpa
	zS59/jxJaontBw46ZkQZutYWaR1RZBx5SLGEotw+9KqGQ9JKVdwIcph0+Lpo6HMWCaGt9M4IX5e
	sAblWnHb15+yF2b8KCQQeGgy3MFYQBbsSex+dL0WGM5tgX9QywQfoxuFBXP+6VfkL2EZhz38Tl1
	tArxCa5fhQQe8Keq3P0gtrucSVuwvgnVwBm93Q+mxzKRzVhEPLceMKFmgVR0dHlV9Oeu375Jep0
	2/yd
X-Received: by 2002:a05:6820:6ae5:b0:71e:17e:50e6 with SMTP id
 006d021491bc7-73ac7e8ffb2mr2183170eaf.74.1797970170913; Tue, 22 Dec 2026
 12:09:30 -0800 (PST)
Received: from 587054872955 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 14:09:30 -0600
From: matti.paksula@gmail.com
In-Reply-To: <aykyiKewe5EaTpsn@black.igk.intel.com>
References: <20261206100349.15-1-matti.paksula@gmail.com> <ax_IN3a8rwffYnWP@black.igk.intel.com>
 <CABE=HBkcYoWQqs_h3emTqEhAQeP0-n=4LrGbptt6BcNoVeBhmg@mail.gmail.com> <aykyiKewe5EaTpsn@black.igk.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:09:30 -0600
X-Gm-Features: Aa3M54qbhU0eccHrX3ntRkA-e-v13sUx-7BBW6xS5cNgcaR-9w7lDnj3US5zeZc
Message-ID: <CABE=HBmqpxBD=RbM-HDot6AA7AFASOH_PMYb5vv0SUrDZEn7HQ@mail.gmail.com>
Subject: [PATCH v3] usb: typec: ucsi: Limit ucsi_run_command() return value to
 buffer size
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Matti Paksula <matti.paksula@gmail.com>

On a ThinkPad X1 Carbon Gen 14, the PPM reports 24 bytes in response to
UCSI_GET_PDOS even though ucsi_get_pdos() asks for four PDOs into a
16-byte buffer. Because ->read_message_in() only reads size bytes,
ucsi_run_command() ends up returning a length larger than the data
actually read into the caller's buffer.

ucsi_get_pdos() then counts six PDOs from the first request. If the
second request returns two more, con->num_pdos becomes 8 on the 7-entry
con->src_pdos array and the power supply driver reads past the end:

  UBSAN: array-index-out-of-bounds in drivers/usb/typec/ucsi/psy.c:122:23
  index 7 is out of range for type 'u32 [7]'

ucsi_register_altmodes() trusts the return value the same way over its
2-entry alt array.

Limit the length returned by ucsi_run_command() to size when a buffer
was passed, and log a debug message when the CCI length is larger. Use
dev_dbg() rather than a warning because a longer reply is not always a
firmware bug: UCSI_GET_ERROR_STATUS returns 16 bytes while
ucsi_read_error() intentionally reads only the first 2.

Fixes: 1f4642b72be7 ("usb: typec: ucsi: Retrieve all the PDOs instead
of just the first 4")
Cc: stable@vger.kernel.org
Signed-off-by: Matti Paksula <matti.paksula@gmail.com>
---
Changes in v3:
Rebase on top of Greg's usb-next and resend with 7bit transfer encoding
(v2 was sent as quoted-printable, which soft-wrapped the hunk headers).

Changes in v2:
Use dev_dbg() in ucsi_run_command() when a reply is larger than the
buffer (since UCSI_GET_ERROR_STATUS legitimately returns 16 bytes into a
2-byte buffer), drop the unrelated psy.c check, name ucsi_run_command()
in the subject, and rewrite the commit message more plainly without the
incorrect EPR > 7 claim.

 drivers/usb/typec/ucsi/ucsi.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce7..12c76b2d22 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -130,6 +130,7 @@ static int ucsi_run_command(struct ucsi *ucsi, u64
command, u32 *cci,
 			    void *data, size_t size, void *msg_out,
 			    size_t msg_out_size, bool conn_ack)
 {
+	size_t len;
 	int ret, err;

 	*cci = 0;
@@ -163,7 +164,18 @@ static int ucsi_run_command(struct ucsi *ucsi,
u64 command, u32 *cci,
 	if (ret)
 		return ret;

-	return err ?: UCSI_CCI_LENGTH(*cci);
+	if (err)
+		return err;
+
+	len = UCSI_CCI_LENGTH(*cci);
+	if (data && len > size) {
+		dev_dbg(ucsi->dev,
+			"Command 0x%02x returned %zu bytes, using %zu\n",
+			(unsigned int)UCSI_COMMAND(command), len, size);
+		return size;
+	}
+
+	return len;
 }

 static int ucsi_read_error(struct ucsi *ucsi, u8 connector_num)
-- 
2.56.1
