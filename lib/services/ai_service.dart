class AiService {
  // Simulate multilingual translation
  Future<String> translate({
    required String text,
    required String targetLanguage,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    // Mock translations for demo
    if (targetLanguage == 'Swahili' && text.contains('Ọpọlọpọ eniyan')) {
      return 'Watu wengi wanataka kujua jinsi nilivyoanza kazi yangu ya ubunifu.';
    }
    
    return "[Translated to $targetLanguage]: $text";
  }

  // Simulate Toxicity Detection
  Future<ToxicityResult> analyzeToxicity(String text) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Simple mock logic
    if (text.toLowerCase().contains('badword')) {
      return ToxicityResult(isToxic: true, score: 0.98, reason: 'Hate Speech');
    }
    
    return ToxicityResult(isToxic: false, score: 0.02);
  }

  // Simulate Brand Matching
  Future<List<BrandMatch>> getBrandMatches(String creatorId) async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      BrandMatch(brandName: 'Safaricom', compatibility: 0.94, campaign: 'Internet kwa Kila Mtu'),
      BrandMatch(brandName: 'Jumia', compatibility: 0.88, campaign: 'Tech Week'),
    ];
  }
}

class ToxicityResult {
  final bool isToxic;
  final double score;
  final String? reason;

  ToxicityResult({required this.isToxic, required this.score, this.reason});
}

class BrandMatch {
  final String brandName;
  final double compatibility;
  final String campaign;

  BrandMatch({required this.brandName, required this.compatibility, required this.campaign});
}
