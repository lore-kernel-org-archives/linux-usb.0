Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211271;
	b=qG8Cvc/GcMsQjjZYGORBhF28205antMQ4MHFYB5AhnlAMTuHG6Egwr8m5Zf9tfCk57Rh
	 RZ5reQOKuYaPJM8Hrd8t2Irmk7FceoMRHe7XJJghbyDEao4OWi/uStM6BJWw50UZfenSH
	 dL+2n+H4oIMHtEE6SHaqTmUG09dKRlX1UjGNY33UuRGdfLdvGSLNzZAiJNNArhTKGAye9
	 nheN63dzLAg3g52WNTQTN0wYff9l4c02Z2676xDAMonFJVQyLYvMoPXni8d4X9n1AfuHB
	 P9ciLyRtYH27pWtMqpFhWYNe1Mfvwi7L4YFuiRW5ETTOBQwIoWnGASmXJZjqbP4ymZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RTHyhGNstM/CkCYAzjNIxy/wBV6GGLr926vi2+Ii0Qo=;
	b=vZjaPtM/RCGMwGM7pEo7VSlYf6GLMch48m0DIv6F260KGSVvgCSw2EgAlbpBJr49OE0f
	 QtpYzo5nQ1ALVQl2nR9u5VFq0zTylHuSheycQEf+gkusSI4YScYJcwG2GV3blb98IYKOQ
	 V9wMF+KKJKMm/zzh2UFjfz62ZuAJ4WTnVMA2nCwr3+/anhf9wL81XWC2kUZ0xfg1gLP77
	 FyCeZAbmIAEmoyAOkSjQYAXTBQ7ZfvmtIKKRj7a+bduvLeagcxfNUJIh6UCdc2TJFP5CY
	 3FJnkmwR0A1jx5pWvcn6/HlgtkW8Mn9P4vVRgGmQvQ3z/y+OiE8ApCz2gLNHH6ABq/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTPkpyFy;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B7E606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 01:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTPkpyFy
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b271e573adso1131971b3a.2
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 17:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797211270; x=1797816070; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RTHyhGNstM/CkCYAzjNIxy/wBV6GGLr926vi2+Ii0Qo=;
        b=iTPkpyFyXnZGgqwMQ3uY/lFZVSPReCxGf/QvvPDCRveeHDjWpeg9YFNzXhoQPeVdj4
         jxvZ1YUhtl3Hxa+a+KBL6T7n0sVMO3Z5xChi++Z7OR2dmGLN8ty2ybOzUxCMVd9g59Nz
         cfLWkUuGhPC86+HjkYz3nP5oCvwaIwya2gan7RZB2tnScFFB+e77SAg08pzk+3oDaooA
         rojkwFvVzgBE2dNfh0k4msMgwjoZnJ2AedPZSKEhUZeM+KqF3aZBmhyz64Sp6usIPsUi
         9ycQsa0DY2srBnab0VjnQfp10Ql+a77ZSer212mMeyjY179x5mbVRFmTtiELIb07DUg+
         PWug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211270; x=1797816070;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTHyhGNstM/CkCYAzjNIxy/wBV6GGLr926vi2+Ii0Qo=;
        b=pkPsZjC0H4P5slKIz+Wfr9Qbr7DhYHHswSrrYbYzEs1olVFPbr5yjCu3iIlXICbGTv
         cP/6mxFH6pg4o28poNNYy8asdBfmDocCHloRiOaN5j9ume6ZL5XKKLUybofCgbZCypfJ
         4DrBeWD7gmTGJeOT+0wbWBO9Pz9ju2bAJ5TKQPa8Rp9nYK+XowsUrsM7tZLWY0opI0HE
         49AMas7TRWcziVPe2IvHpuCm32OeIpiUis04gEzhsy7rl7Z+keBx05yoOolZucRXhv50
         cL0HHCf2cx2muM515vxNZfPfR/oOE2zbxQK01hIiXd8dsf5nokYo7YawJpNPbNCTY6Rz
         qzHg==
X-Gm-Message-State: AB4q+uGqkRNUEFVjLjPeZvjLDWvoKFIzs6TdKZ7BCaJDlKJB9Ty+2rSd
	7qVVBUFDkWP+OKJeWh8E649jnQ9ITXLwVt+qKodst1n0omUFIbNZ4Ozc
X-Gm-Gg: AZFdTZe6TO9aVTGQCN34s+f7pRlTp64vTguH6Sxkn82swtGuf1tCQb+w5SGPxQm6i0O
	gwwg43mGo6oUEXdBtJFJ+OpYPlWknDq/lwkiwB9FXtu59z8LdCaSFjN86LqO8Niu+36Lcuohurr
	3FPLmqCwDP6LnbhQxCgQ4qfhJaFZrwaTqBB3Sb7Y3HF3Bf5a3O4dU+YapWj87a23DeBsvKTxjwq
	YWTRyIBAs2FLDLFMohiAjN+WRQBf4k0pLXt3yd6pzVIdlwi4nfoP6UMBiyzGg3lDUN2zAT7lvTw
	JIg0ot7aIwTk+2NdB+HKRBacl4xeGxRni3DyxYoOE23lpKXeY+ipYH5otqb0DxoeYl8hEf3awee
	VT3ZrjFzgYD5xtEzCxtk1AR/mQi7/aGhAdlvNNW2ypLuopzMOFiZ0iI3gDP7AvOWoLgCVEF31zV
	ITYLHZUkhv1ehiHKTcK1d/4eHAUksn0U6W2NMBuJxgabAcnB84d2MwKyVg5eeCXswtchYw/q/Ph
	5NKcl7l6ZfC/67AgRSs06rU83KRbksWK98OIZ+BSU0RrDy5Kgk4FCwA/Z5AX8fI0wEKJPICKWo2
	a0l/nN2J9dc9c1VFXtFWjSFCHLE+HcixyO2b+YuT42ZKL5zE+0XUjKMU50tqHfbADSMP6e7xS3Q
	+Av9fDkq3hAzrStJoG2ca2gHzkFOr1aUvngA=
X-Received: by 2002:a05:6a00:2999:b0:8a0:683b:f662 with SMTP id d2e1a72fcca58-8e9e809910dmr3245492b3a.5.1797211270434;
        Sun, 13 Dec 2026 17:21:10 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535d066sm2060593b3a.37.2026.12.13.17.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 17:21:10 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] usb: typec: ucsi: gaokun: Forward HPD low on a switch
 to USB only
Date: Mon, 14 Dec 2026 09:59:50 +0900
Message-ID: <179720998845.513.9107295685391571966.gaokun-hpd-v3-2@gmail.com>
In-Reply-To: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
References: <179720998844.513.1797595033302301904.gaokun-hpd-v3@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

VGhlIEVDIGNhbiBkZXNjcmliZSBhIFVTQi1vbmx5IHBvcnQgd2l0aCBhIHZhbGlkIENDIG9yaWVu
dGF0aW9uLiBJZgpzdWNoIGFuIHVwZGF0ZSBjYXJyaWVzIEhQRCBsb3cgaW1tZWRpYXRlbHkgYWZ0
ZXIgYSBEUCBoaWdoLCB0aGUgU1ZJRApoYXMgYWxyZWFkeSBjaGFuZ2VkIHRvIFVTQl9TSURfUEQs
IGJ1dCB0aGUgcG9ydCBpcyBzdGlsbCBhdHRhY2hlZC4KTmVpdGhlciB0aGUgRFAgbm9yIHRoZSBw
aHlzaWNhbCBkZXRhY2ggcGF0aCBpbmZvcm1zIHRoZSBIUEQgYnJpZGdlLgoKUmVwbGF5aW5nIDA5
IDE5IGZvbGxvd2VkIGJ5IDA1IDA5IGFzIHRoZSB0d28gRUMgYnl0ZXMgZm9yIG9uZSBwb3J0Cmxl
YXZlcyB0aGUgYnJpZGdlIGNvbm5lY3RlZC4gQm90aCByZXBvcnRzIGhhdmUgYmVlbiBzZWVuIHNl
cGFyYXRlbHkKb24gaGFyZHdhcmUuIFRoZSB0cmFuc2l0aW9uIGJldHdlZW4gdGhlbSB3YXMgc2lt
dWxhdGVkLgoKRm9yd2FyZCBhbiBleHBsaWNpdCBsb3cgaW4gVVNCLW9ubHkgbW9kZSB3aXRoIGEg
dmFsaWQgb3JpZW50YXRpb24KaWYgdGhlIGJyaWRnZSBsYXN0IHNhdyBoaWdoLiBSZW1lbWJlciB0
aGF0IGxvdyB1bnRpbCB0aGUgbmV4dCBEUCBoaWdoCm9yIGRldGFjaCBzbyBhIHN1YnNlcXVlbnQg
RFAgbG93IGNhbm5vdCByZXBlYXQgdGhlIGRpc2Nvbm5lY3QuIEtlZXAKZm9yd2FyZGluZyB0aGUg
Zmlyc3QgRFAgbG93IG9uIGEgbmV3IGF0dGFjaG1lbnQgYW5kIHJlcGVhdGVkIERQIGhpZ2hzLApp
bmNsdWRpbmcgSFBEIElSUXMuCgpMZWF2ZSBhIFVTQiByZXBvcnQgd2l0aCBIUEQgaGlnaCBhbmQg
YW4gYXR0YWNoZWQgcG9ydCB3aXRoIG5vIG11eAphbG9uZS4gTmVpdGhlciBwcm92aWRlcyB0aGUg
ZXhwbGljaXQgZGlzY29ubmVjdCB1c2VkIGhlcmUuCgpTaWduZWQtb2ZmLWJ5OiBMZWUgWW91bmdq
b29uIDxnZXRmZXVzQGdtYWlsLmNvbT4KLS0tClRoaXMgaXMgdGhlIHByZXZlbnRpdmUgZm9sbG93
LXVwIHRvIHBhdGNoIDEuIFRoZSBFQyByZXBvcnQgYWxvbmUKZG9lcyBub3QgdGVsbCB1cyBob3cg
bG9uZyBVU0Itb25seSBtb2RlIHdpbGwgbGFzdC4gQSByZXR1cm4gdG8KRFAgaGlnaCBhZnRlciBh
IFVTQi1vbmx5IGxvdyB0aGVyZWZvcmUgcmVwb3J0cyBhIG5ldyBjb25uZWN0aW9uLgoKVGhlIHRl
c3Qgc2VxdWVuY2UgMDkgMTkgLT4gMDUgMDkgLT4gMDkgMDkgLT4gMDkgMTkgbW9kZWxzIERQIGhp
Z2gsClVTQi1vbmx5IGxvdywgRFAgbG93IGFuZCBEUCBoaWdoLiBUaGUgZXhwZWN0ZWQgYnJpZGdl
IG5vdGlmaWNhdGlvbnMKYXJlIGhpZ2gsIGxvdywgaGlnaC4gVGhlIG11eCBhbmQgUEFOIGFja25v
d2xlZGdlbWVudCBzdGlsbCBydW4KZm9yIGVhY2ggdXBkYXRlLiBObyBVU0IgMyBzcGVlZCBvciBQ
SFkgcmVjb3ZlcnkgY2xhaW0gaXMgbWFkZS4KCk9wZW5BSSBDb2RleCBhc3Npc3RlZCB3aXRoIGNv
ZGUsIHRlc3RpbmcsIGxvZyBhbmFseXNpcyBhbmQgd3JpdGluZy4KCiBkcml2ZXJzL3VzYi90eXBl
Yy91Y3NpL3Vjc2lfaHVhd2VpX2dhb2t1bi5jIHwgNDEgKysrKysrKysrKysrKysrLS0tLS0tCiAx
IGZpbGUgY2hhbmdlZCwgMzAgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvZHJpdmVycy91c2IvdHlwZWMvdWNzaS91Y3NpX2h1YXdlaV9nYW9rdW4uYyBiL2RyaXZl
cnMvdXNiL3R5cGVjL3Vjc2kvdWNzaV9odWF3ZWlfZ2Fva3VuLmMKaW5kZXggMWZlM2ExOGE1MzEx
ZWFkNzExODUzNTMxYzdkMGEzOGQ1ZWY0YjA3MC4uNTZmNmU3MzUxMGZhNjMxMTk0ODk3NjczNTIx
ZDdmOWMwMGNhMGM3YiAxMDA2NDQKLS0tIGEvZHJpdmVycy91c2IvdHlwZWMvdWNzaS91Y3NpX2h1
YXdlaV9nYW9rdW4uYworKysgYi9kcml2ZXJzL3VzYi90eXBlYy91Y3NpL3Vjc2lfaHVhd2VpX2dh
b2t1bi5jCkBAIC0xMDQsNiArMTA0LDcgQEAgc3RydWN0IGdhb2t1bl91Y3NpX3BvcnQgewogCXU4
IGhwZF9zdGF0ZTsKIAl1OCBocGRfaXJxOwogCWJvb2wgaHBkX2Nvbm5lY3RlZDsKKwlib29sIGhw
ZF9sb3dfaW5fdXNiOwogfTsKIAogc3RydWN0IGdhb2t1bl91Y3NpIHsKQEAgLTMwNSw2ICszMDYs
MzMgQEAgc3RhdGljIGludCBnYW9rdW5fdWNzaV9yZWZyZXNoKHN0cnVjdCBnYW9rdW5fdWNzaSAq
dWVjLCBpbnQgZXhwZWN0ZWQpCiAJcmV0dXJuIGlkeCArIDE7CiB9CiAKK3N0YXRpYyB2b2lkIGdh
b2t1bl91Y3NpX25vdGlmeV9ocGQoc3RydWN0IGdhb2t1bl91Y3NpX3BvcnQgKnBvcnQpCit7CisJ
Ym9vbCBkZXRhY2hlZCwgdXNiX29ubHk7CisKKwlkZXRhY2hlZCA9IHBvcnQtPmNjeCA9PSBVU0JD
X0NDWF9OT05FICYmIHBvcnQtPm11eCA9PSBVU0JDX01VWF9OT05FOworCXVzYl9vbmx5ID0gcG9y
dC0+bXV4ID09IFVTQkNfTVVYX1VTQl8yTCAmJgorCQkgICAocG9ydC0+Y2N4ID09IFVTQkNfQ0NY
X05PUk1BTCB8fCBwb3J0LT5jY3ggPT0gVVNCQ19DQ1hfUkVWRVJTRSk7CisKKwkvKiBBIG5ldyBw
YXJ0bmVyIG11c3Qgc3RpbGwgZ2V0IGl0cyBmaXJzdCBEUCByZXBvcnQsIGV2ZW4gaWYgbG93LiAq
LworCWlmIChkZXRhY2hlZCkKKwkJcG9ydC0+aHBkX2xvd19pbl91c2IgPSBmYWxzZTsKKworCWlm
IChwb3J0LT5zdmlkID09IFVTQl9UWVBFQ19EUF9TSUQpIHsKKwkJLyogQSBEUCBsb3cgbWF5IGZv
bGxvdyB0aGUgc2FtZSBkaXNjb25uZWN0IHJlcG9ydGVkIGluIFVTQiBtb2RlLiAqLworCQlpZiAo
IXBvcnQtPmhwZF9zdGF0ZSAmJiBwb3J0LT5ocGRfbG93X2luX3VzYikKKwkJCXJldHVybjsKKwl9
IGVsc2UgaWYgKCghZGV0YWNoZWQgJiYgIXVzYl9vbmx5KSB8fCBwb3J0LT5ocGRfc3RhdGUgfHwg
IXBvcnQtPmhwZF9jb25uZWN0ZWQpIHsKKwkJcmV0dXJuOworCX0KKworCXBvcnQtPmhwZF9jb25u
ZWN0ZWQgPSBwb3J0LT5ocGRfc3RhdGU7CisJcG9ydC0+aHBkX2xvd19pbl91c2IgPSB1c2Jfb25s
eTsKKwlkcm1fYXV4X2hwZF9icmlkZ2Vfbm90aWZ5KCZwb3J0LT5icmlkZ2UtPmRldiwKKwkJCQkg
IHBvcnQtPmhwZF9zdGF0ZSA/IGNvbm5lY3Rvcl9zdGF0dXNfY29ubmVjdGVkIDoKKwkJCQkgIGNv
bm5lY3Rvcl9zdGF0dXNfZGlzY29ubmVjdGVkKTsKK30KKwogc3RhdGljIHZvaWQgZ2Fva3VuX3Vj
c2lfaGFuZGxlX3VzYl9tb2RlKHN0cnVjdCBnYW9rdW5fdWNzaV9wb3J0ICpwb3J0KQogewogCXN0
cnVjdCBnYW9rdW5fdWNzaSAqdWVjID0gcG9ydC0+dWNzaTsKQEAgLTMyNywxNyArMzU1LDggQEAg
c3RhdGljIHZvaWQgZ2Fva3VuX3Vjc2lfaGFuZGxlX3VzYl9tb2RlKHN0cnVjdCBnYW9rdW5fdWNz
aV9wb3J0ICpwb3J0KQogCWlmIChyZXQpCiAJCWRldl9lcnIodWVjLT5kZXYsICJmYWlsZWQgdG8g
c2V0IG11eCAlZFxuIiwgcmV0KTsKIAotCS8qIEEgcGh5c2ljYWwgZGV0YWNoIGNhbiBjbGVhciB0
aGUgRFAgU1ZJRCB0b2dldGhlciB3aXRoIEhQRC4gKi8KLQlpZiAocG9ydC0+YnJpZGdlICYmCi0J
ICAgIChwb3J0LT5zdmlkID09IFVTQl9UWVBFQ19EUF9TSUQgfHwKLQkgICAgIChwb3J0LT5ocGRf
Y29ubmVjdGVkICYmIHBvcnQtPmNjeCA9PSBVU0JDX0NDWF9OT05FICYmCi0JICAgICAgcG9ydC0+
bXV4ID09IFVTQkNfTVVYX05PTkUgJiYgIXBvcnQtPmhwZF9zdGF0ZSkpKSB7Ci0JCXBvcnQtPmhw
ZF9jb25uZWN0ZWQgPSBwb3J0LT5ocGRfc3RhdGU7Ci0JCWRybV9hdXhfaHBkX2JyaWRnZV9ub3Rp
ZnkoJnBvcnQtPmJyaWRnZS0+ZGV2LAotCQkJCQkgIHBvcnQtPmhwZF9zdGF0ZSA/Ci0JCQkJCSAg
Y29ubmVjdG9yX3N0YXR1c19jb25uZWN0ZWQgOgotCQkJCQkgIGNvbm5lY3Rvcl9zdGF0dXNfZGlz
Y29ubmVjdGVkKTsKLQl9CisJaWYgKHBvcnQtPmJyaWRnZSkKKwkJZ2Fva3VuX3Vjc2lfbm90aWZ5
X2hwZChwb3J0KTsKIAogCWdhb2t1bl9lY191Y3NpX3dyaXRlX3Bhbl9hY2sodWVjLT5lYywgQklU
KGlkeCkpOwogfQo=
